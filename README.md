## Model atmospheres for G, F, A, B, and O stars. by Kurucz, R.L.

LTE stands for Local Thermodynamic Equilibrium, a foundational assumption
in  stellar  astrophysics  where  the  physical  state of the  gas at any
specific depth  in a star's  atmosphere is governed solely  by its  local
temperature  and  density,  matching  the thermodynamic  laws of an ideal
closed box at that exact temperature.

**Why LTE Is Needed in Stellar Atmospheres**

A  star's  atmosphere  is not in global thermodynamic equilibrium because
energy  constantly  flows  outward  and  escapes  into space as radiation
(meaning the  radiation  field is anisotropic and does  not follow a pure
blackbody curve). However, if particle collisions occur frequently enough
relative to radiative transitions,  the gas locally behaves as if it were
in equilibrium.

**Core Governing Laws Under LTE**

Assuming LTE  dramatically  simplifies  radiative  transfer  calculations
because atomic populations and emission properties depend only  on  local
state variables (T and electron density $n_e$) rather  than the non-local
radiation field:

* Velocity Distribution. Particles follow a local Maxwell-Boltzmann
  distribution at the local kinetic temperature $T$.
* Excitation States. The ratio of atoms in different energy levels is set
  by the Boltzmann equation.
* Ionization Balance.  The  fraction of atoms in each ionization stage is
  set by the Saha equation.
* Source Function. The ratio of emission to absorption coefficients
  $S_v=J_v/\alpha_v$ equals the Planck blackbody function $B_v(T)$ at the
  local temperature.

**When LTE Holds vs. Breaks Down**

* Where LTE Holds Well. Deeper photospheric layers and main-sequence A, F,
  and G stars,  where high gas density ensures collisional excitation and
  ionization dominate over radiative processes.
* Where LTE Breaks Down (Non-LTE / NLTE).
  - Hot O and B stars ($T_{\text{eff}}\gtrsim 30,000 K$). Intense ultraviolet
    radiation drives photoionization and radiative excitation faster than
    collisions can restore equilibrium.
  - Low-density  atmospheres (Supergiants and upper chromospheres). Fewer
    collisions per second allow  the  radiation  field to decouple atomic
    level populations from the local kinetic temperature.
  - Cores of strong spectral lines. Lines like $H_{\alpha}$ or
    $C_{\alpha} II H$ & $K$ form high in the atmosphere where photons escape
    easily, causing the line core to drop below the local Planck function.

**Main concept**

A grid of  LTE model atmospheres is presented for effective temperatures
ranging from 5500  to  50,000 K, gravities from the main sequence down to
the radiation-pressure limit, and abundances solar, 1/10 solar, and 1/100
solar.  The  models  were  computed by use of a statistical distribution-
function representation of the  opacity of almost a million atomic lines.
For each model the temperature structure,  fluxes,  UBV  and uvby colors,
bolometric correction, and Balmer line profiles are tabulated. The solar-
abundance models are compared with narrow-, intermediate-,  and wide-band
photometry and found to be in good agreement  with  the  observations for
effective temperatures above 8000 K.  Excellent agreement exists with the
spectrophotometry  and  Balmer  line profiles of Vega. A small systematic
error  in  the  colors  of  late  A  and  F  stars  is probably due to an
overstimate of convection in weakly convective models.  This  error  does
not  seem  to  affect  greatly  the  use  of  the  predicted  colors  for
differential  studies.  The  solar  model has approximately a 2% error in
the V flux because molecular lines were not included.

Robert L. Kurucz's  1979  paper, "Model atmospheres for G, F, A, B, and O
stars" (ApJS, 40, 1), presents a foundational grid of local thermodynamic
equilibrium (LTE) stellar atmosphere models computed with the ATLAS code
 You can view the reference record on ADS.

**Parameter Grid & Physics**

* **Effective temperature $\left(T_{\text{eff}}\right)$**: 5,500 K to 50,000 K
* **Surface gravity $\log g$**: From main-sequence values down to the
  radiation-pressure limit
* **Metallicity / abundances**: Solar, 1/10 solar, and 1/100 solar
* **Line blanketing**: Uses opacity distribution functions (ODFs) covering
  roughly $10^{6}$ atomic lines
* **Tabulated outputs**: Temperature–optical-depth structures, emergent
  fluxes, Johnson UBV and Strömgren uvby colors, bolometric corrections,
  and Balmer line profiles

**Data & Practical Caveats**

* **Catalog / grid numbering**: The published 1979 paper set corresponds
  to the first 284 models in the expanded 1,200-model Kurucz grid (VizieR
  catalog `VI/39`, also archived as `1993yCat.6039....0K`).
* **Strengths**: Good agreement with observed photometry and Balmer
  profiles above $\sim 8,000$ K.
* **Known limitations**: Late A/F star colors show systematic offsets from
  simplified/overestimated convective treatment, and omitting molecular
  line blanketing introduces $\sim 2\%$ error in the solar V-band flux.


`abund` is the logarithmic metal abundance relative to the Sun
$\left(\log[\text{M/H}]\right) \ \text{or} \ \left([\text{Fe/H}]\right)$
measured in dex.

**What the Values Mean in the Kurucz Grid**

* **`0.00` (Solar metallicity)**: The star has the same heavy-element
  fraction (all elements heavier than helium) as the Sun
  (`ABUNDANCE SCALE 1.`).
* **Positive values (`+0.50`, `+1.00`)**: Metal-rich stars for example,
  `+1.00` means $10^{+1.0} = 10\times$ the solar metal abundance.
* **Negative values (`-0.50`, `-1.00`, `-2.00`, `-3.00`)**: Metal-poor
  stars for example, -1.00 means $10^{-1.0} = 0.1\times$ (one-tenth)
  the solar metal abundance.
* **`-9.99`**: Kurucz's special flag value representing a virtually
  metal-free atmosphere $10^{-9.99} \approx 0$ metals, consisting
  purely of hydrogen and helium).

In the parameter line (`5500. 0.00 0.00`), `abund` is the third
number (`0.00`).

In the Table 4 atmosphere header (`ABUNDANCE SCALE 1`), Kurucz writes
the linear scale factor $10^{\text{abund}} = 10^{0.00} = 1.0$.


**Examine rows 34–43 of `readfile.f90` next (logFlux and BF equations)**

Rows 34–43 loop through all 342 wavelengths, convert Kurucz's Eddington
flux $H_{\nu }$ into logarithmic flux per unit wavelength
$\left(\log_{10} F_\lambda\right)$ and calculate the spectral line-blocking
fraction (**BF**).

Here is the line-by-line breakdown of that loop:

```
do i = 1, 342
    if (hnu(i) <= 0.0) cycle
    f1 = log10(1.19917e18*hnu(i) / wave(i)**2)
    if (cont(i) /= 0.0) then
        f2 = 1.0-hnu(i) / cont(i)
    else
        f2 = 0.0
    end if
    print 101, wave(i), f1, f2
end do
```

* `do i = 1, 342`: Steps through each wavelength bin from `22.9` nm
  (`i = 1`) to `20000.0` nm (`i = 342`).
* `if (hnu(i) <= 0.0) cycle`: Immediately skips to the next wavelength
  if the emergent flux is zero or negative (such as the first 39 far-UV
  wavelengths in Model 1). Because $\log_{10}(0)$ is $-\infty$, skipping
  these prevents runtime crashes and `NaN` values.
* `f1 = log10(1.19917e18*hnu(i) / wave(i)**2)`: This converts Kurucz's
  frequency-based Eddington flux $H_{\nu}$ into the physical surface
  flux per unit wavelength $F_{\lambda}$.
  - Astrophysical flux relation: Physical surface flux is $F_\nu = 4\pi H_\nu$,
    and converting from per-Hertz $(\nu)$ to per-wavelength $(\lambda)$
    multiplies by $c / \lambda^2$: $F_{\lambda}=\frac{2\pi c}{\lambda^2}H_v$
  - where `1.19917e18` comes from:
    - Speed of light: $c \approx 2.99792458 \times 10^{10}\text{cm/s} = 2.99792458 \times 10^{17}\text{nm/s}$
    - Multiplying by $4\pi$ gives: $4\pi \times 2.99792458 \times 10^{17} \approx 3.7673 \times 10^{18}$
    - Note that Kurucz's original 1993 `readfile.f` used `1.19917E18` ($4 \times 2.997925 \times 10^{17}$,
      i.e., $4 c H_\nu / \lambda^2$ without the factor of $\pi$, which
      simply shifts $\log_{10} F_\lambda$ by a constant offset of $\log_{10}(\pi) \approx 0.49715\text{ dex}$).
  - `/ wave(i)**2`: Divides by $\lambda^{2}$ (in $\text{nm}^{2}$).
  - `log10(...)`: Takes the base-10 logarithm so the spectrum spans a
    clean dynamic range for plotting.

```
if (cont(i) /= 0.0) then
  f2 = 1.0-hnu(i) / cont(i)
else
  f2 = 0.0
end if
```

* **Physical meaning**: `hnu(i)` is the true emergent flux with spectral
  absorption lines included, while `cont(i)` is the theoretical continuum
  flux without absorption lines.
* `1.0 - hnu(i) / cont(i)`: Measures the fraction of continuum light
  absorbed (blocked) by atomic and molecular lines in that wavelength bin:
  - **$BF \approx 0.0$**: Almost no absorption lines (emergent flux equals
    continuum).
  - **`BF → 1.0`**: Heavy line blanketing (nearly all continuum flux at
    that wavelength is absorbed by spectral lines, typical in the UV of
    cool stars like $5500\text{ K}$).
* `if (cont(i) /= 0.0)`: Guards against division by zero when continuum
   flux is zero.
* `print 101, wave(i), f1, f2`: Prints the three values using format `101`
   (`format(f9.1, f10.5, f6.3)`), aligning `lambda` (9 chars, 1 decimal),
   `logFlux` (10 chars, 5 decimals), and `BF` (6 chars, 3 decimals).

Rows `47–60` advance past the leftover Model 2 parameter line and read
Model 1's `45`-line atmospheric depth structure (Table 4) line by line.

Here is the exact breakdown of rows `47–60`:

```
! Skip the stray Model 2 parameter line ("5500.  0.50  0.00") left in main
read(in_unit, '(a)') line

! 4. Model 1 Atmosphere Structure (Table 4: 45 lines)
do model = 1, 1
  read(in_unit, '(a)') line
  print '(i5, a)', model, line

  num = 45
  do i = 2, num
    read(in_unit, '(a)') line
    print '(a)', line
  end do
end do
```

* `read(in_unit, '(a)') line`:
  - In the fulzl `main` file, all 1,200 flux blocks appear first,
    followed by all 1,200 atmosphere structure blocks.
  - When you trimmed, the parameter header line for Model 2
    (`  5500.  0.50  0.00`) remained right between Model 1's flux
    block and Model 1's atmosphere structure block.
  - This single read consumes that line into line without printing
    it, positioning the file pointer directly on
    `TEFF   5500. GRAVITY 0.000 LTE`.

**Model Loop & Header Line (Rows `51–53`)**

```
do model = 1, 1
  read(in_unit, '(a)') line
  print '(i5, a)', model, line
```

* `do model = 1, 1`: Loops over just Model 1 (instead of `1, 1200`
  in the full catalog).
* `read(in_unit, '(a)') line`: Reads the first line of the Table 4
  block (`TEFF 5500. GRAVITY 0.000 LTE`) as an 80-character string.
* `print '(i5, a)', model, line`: Prints the model number (`1`)
  right-aligned in 5 columns (`i5`), immediately followed by the
  80-character header text (`a`), producing:
  `1TEFF  5500. GRAVITY 0.000 LTE`

```
num = 45
do i = 2, num
  read(in_unit, '(a)') line
  print '(a)', line
end do
```

* `num = 45`: Sets the total number of lines in this Table 4 block.
  In the Kurucz dataset:
  - Models 1–609 have 40 depth layers + 3 header lines + 2 footer
    lines = 45 lines total.
  - Models 610–1200 have 64 depth layers + 3 header lines + 2 footer
    lines = 69 lines total (which is why the original code had
    `IF(MODEL.GT.609) NUM=69)`.
* `do i = 2, num`: Since line 1 (`TEFF...`) was already read in
  row 52, this loop reads and prints the remaining 44 lines
  (`i = 2` through `45`):
  - **Lines 2–3**: `ABUNDANCE SCALE 1`. and
    `READ DECK6 40 RHOX,T,P,XNE,ABROSS,ACCRAD,VTURB`
  - **Lines 4–43**: The 40 atmospheric depth rows (`RHOX`, `T`, `P`,
    `XNE`, `ABROSS`, `ACCRAD`, `VTURB`)
  - **Lines 44–45**: `PRADK 1.2196E+00` and `BEGIN ITERATION 3 COMPLETED`


Rows `61–65` close the open file handle, define the three reusable output
layout templates (`101`, `103`, `104`), and terminate the program.

Here is the exact breakdown of rows `61–65`:

```
close(in_unit)

  101 format(f9.1, f10.5, f6.3)
  103 format(' Model', i5, ': Teff=', f7.0, ' grav=', f6.2, ' Abun=', f6.2)
  104 format('   lambda   logFlux    BF')

end program
```

* `close(in_unit)`: Releases file unit `10` ('main') back to the operating
  system. While Fortran closes open files automatically at program exit,
  explicitly calling close() is standard practice to flush buffers cleanly.
* format statements are non-executable specifications—Fortran ignores them
  during sequential execution and only looks them up when a print or write
  statement calls their numeric label (`101`, `103`, or `104`):
* **Label `101`**: `format(f9.1, f10.5, f6.3)` (called by `print 101` on row 42)
  - `f9.1`: Prints `wave(i)` as a fixed-point number in 9 columns with
    1 decimal place (e.g., `92.0`).
  - `f10.5`: Prints `f1` (`logFlux`) in 10 columns with 5 decimal places
    (e.g., `-10.89241`).
  - `f6.3`: Prints `f2` (`BF`) in 6 columns with 3 decimal places (e.g.,
    `0.854`).
* **Label `103`**: `format(' Model', i5, ': Teff=', f7.0, ' grav=', f6.2, ' Abun=', f6.2)`
  (called by `print 103` on row 29)
  - Interleaves literal text strings (`' Model'`, `': Teff='`, `' grav='`,
    `' Abun='`) with formatted numeric fields (`i5` for the integer model
    ID, `f7.0` for temperature, and `f6.2` for gravity and abundance).
* **Label `104`**: `format('lambda logFlux BF')` (called by `print 104` on row 32)
  - Prints a static text header with exact spacing aligned to match the
    column widths of format `101` (`9 + 10 + 6 = 25` characters wide).


## Inspect the 7 atmospheric depth columns (`RHOX`, `T`, `P`, `XNE`, `ABROSS`, `ACCRAD`, `VTURB`) and their physical units from `note.tex`**

The 7 atmospheric depth columns in Table 4 (`READ DECK6`) describe the physical
stratification of the stellar photosphere in CGS units from the top of the
atmosphere down into the deeper convective or radiative layers.

Here is the breakdown of each column, its physical meaning, and its standard
Kurucz ATLAS6 / `note.tex` CGS units:


| Column | Header | Physical Quantity | CGS Units | Physical Meaning in the Atmosphere |
| :--- | :---: | :---: | :---: | :---: |
| 1 | 8,200 | +0.183 | -0.155 | -0.286 | +0.047 | +1.92 |


Table 4 Atmospheric Depth Columns (READ DECK6)

| Column | Header | Physical Quantity | CGS Units | Physical Meaning in the Atmosphere |
| :--- | :---: | :---: | :---: | :---: |
| 1 | RHOX | Column mass density ($\int \rho \ dz$) | $g cm^2$ | Mass of gas in a 1 cm² vertical column above that depth layer; serves as the independent vertical depth coordinate. |
| 2 | T | Kinetic temperature | K | Local gas temperature at that atmospheric layer (starts cool near the outer boundary and rises steeply inward). |
| 3 | P	| Total gas pressure | dyn $cm^{-2}$ | Thermal gas pressure $P_{\text{gas}}$ supporting the overlying column weight ($P \approx g$ RHOX in hydrostatic equilibrium). |
| 4 | XNE | Electron number density $n_{e}$ | $cm^3$ |	Number of free electrons per cubic centimeter, controlling continuous opacity ($H^{⁻}$ and electron scattering) and Stark broadening. |
| 5 | ABROSS | Rosseland mean opacity $\kappa_{\text{Ross}}$ |$cm^2 g^{-1}$ | Frequency-averaged mass absorption coefficient governing radiative energy transport through the layer. |
| 6 | ACCRAD | Radiative acceleration $g_{\text{rad}}$ | $cm s^{-2}$ |	Outward acceleration exerted on the gas by radiation pressure; compared directly against surface gravity $g = 10^{\log g}$. |
| 7 | VTURB	| Microturbulent velocity $\xi_{t}$ | $cm s^{-1}$	| Small-scale non-thermal gas velocity broadening spectral lines (0. in the 1979 ATLAS6 models). |


Additional Header & Footer Lines in Table 4

* `TEFF ... GRAVITY ... LTE / ABUNDANCE SCALE ...`: Specifies effective temperature (K), $\log_{10} g (cm \ s^2)$, Local Thermodynamic Equilibrium (LTE), and linear metallicity scale $10^{[\text{M/H}]}$.
* `READ DECK6 40 ...`: Indicates the ATLAS6 atmosphere deck format and number of depth layers (40 for models 1–609; 64 for improved convective models 610–1200).
* `PRADK ...`: Radiation pressure at the top boundary layer $dyn \ cm^{-2}$.

## It has compiled an old version

```bash
gfortran -std=legacy ./VI/39/readfile.f -o ./fluxread

./fluxread < ./VI/39/main > output.txt

head -n 30 output.txt
```

output:

```
1MODELS 1 TO 284 ARE FROM KURUCZ,R.L.,AP.J.SUPP.40,1,1979
 AND ARE IN THE PUBLIC DOMAIN.  MODELS 285 TO 1200 HAVE NOT YET
 BEEN PUBLISHED.  I PLAN TO PUBLISH VISIBLE AND INFRARED COLORS
 FROM THESE FLUXES.   FOR ANY OTHER USE THE FLUXES ARE IN THE
 PUBLIC DOMAIN

      22.9      23.4      24.3      25.2      25.6      26.0      26.6      27.5
      28.3      29.3      30.1      30.9      32.5      34.2      35.1      35.6
      36.5      37.5      38.4      40.0      41.5      42.5      44.5      47.2
      49.4      50.6      51.6      54.0      56.4      58.7      61.2      64.0
      67.1      70.5      73.6      77.0      81.0      85.0      89.0      92.0
      94.0      96.2      98.7     101.2     103.7     106.2     108.7     111.2
     113.7     116.2     118.7     121.0     122.9     125.4     128.5     131.2
     133.7     136.2     138.7     141.0     143.3     145.7     148.2     150.7
     153.2     155.7     158.2     160.8     163.5     166.3     168.8     171.2
     173.7     176.2     178.7     181.5     184.0     186.2     189.2     192.0
     194.0     196.4     198.9     201.2     203.7     206.3     208.8     211.2
     213.7     216.2     218.7     221.2     223.7     226.2     228.7     231.2
     233.7     236.2     238.7     241.2     243.7     246.2     248.7     250.6
     251.9     253.7     256.2     258.7     261.2     263.7     266.2     268.7
     271.2     273.7     276.2     278.7     281.2     283.7     286.2     288.7
     291.2     293.7     296.2     298.7     301.2     303.7     306.2     308.7
     311.2     313.7     316.2     318.7     321.2     323.7     326.2     328.7
     331.2     333.7     336.2     338.7     341.2     343.7     346.2     348.7
     351.2     353.7     356.2     358.7     361.2     363.6     366.1     368.7
     371.2     373.7     376.2     378.7     381.2     383.7     386.2     388.7
     391.2     393.7     396.2     398.7     401.2     403.7     406.2     408.7
     411.2     413.7     416.2     418.7     421.2     423.7     426.2     428.7
     431.2     433.7     436.2     438.7     441.2     443.7     446.2     448.7
     451.2     453.7     456.2     458.7     461.2     463.7     466.2     468.7
```

## It has compiled a new version

```bash
sed -i 's/hnu(i) == 0.0/hnu(i) <= 0.0/' readfile.f90

gfortran readfile.f90 -o fluxread
./fluxread < main > output.txt

tail -n 20 output.txt
```

## Analyse every row with description `readfile.f90`

1. Program Setup & Variable Declarations (Lines 1–8)

```
program readfile
  implicit none
```

* `program readfile / implicit none`: Starts the program and forces you
   to explicitly  declare  every variable's type (preventing accidental
   typo bugs).

```
real, dimension(342)  :: wave, hnu, cont
character(len = 80)   :: line
real                  :: teff, grav, abund, f1, f2
integer               :: i, model, num, ios
integer, parameter    :: in_unit = 10
```

* `wave, hnu, cont`: Three 1D arrays of 342 floating-point numbers to
  store  the  wavelength  grid (wave), total emergent flux (hnu), and
  continuum flux (cont).
* `line`: An `80`-character text buffer matching the exact
  `80`- character record length `(Lrecl 80`) of the Kurucz file.
* `teff, grav, abund`: Store effective temperature ($T_{\text{eff}}$),
  surface gravity ($\log g$), and abundance ($\log[\text{M/H}]$).
* `f1, f`2: Store the calculated $\log(\text{Flux})$ and Blocking
  Fraction (BF).
* `i, model, num, ios`: Loop counters (`i`, `model`), line count (`num`),
  and file-open status code (`ios`).
* `in_unit = 10`: Assigns logical file unit number 10 to your input file.

2. Opening the Input File (Lines 10–14)

```
open(unit = in_unit, file='ttt', status='old', action='read', iostat = ios)
if (ios /= 0) then
  print *, 'Error: Could not open file "proba".'
  stop
end if
```

* `open(...)`: Opens the file named 'main' in read-only mode
  (`status='old'`, `action='read'`).
* `if (ios /= 0)`: If 'main' doesn't exist or can't be opened,
  `ios` is non-zero, so the program prints the error and exits cleanly.

3. Reading the File Header (Lines 17–20)

```
do i = 1, 6
  read(in_unit, '(a)') line
  print '(a)', line
end do
```

* Reads the  first  6 lines of 'main' (`1MODELS 1 TO 284... ` through the
  blank line above `22.9`) as raw text (`'(a)'`) and prints them straight
  to output.

4. Reading the Wavelength Grid (Lines 23–24)

```
read(in_unit, '(8f10.1)') wave
print '(8f10.1)', wave
```

* `read(in_unit, '(8f10.1)') wave`: Reads 342 floating-point numbers into
  `wave`, expecting 8 numbers per line, each 10 characters wide with 1
  decimal place (`22.9` to `20000.0` nm). Because `342 / 8 = 42.75`,
  Fortran automatically reads 43 lines (42 full lines of 8 + 1 line of 6).

5. Reading & Computing Model 1 Fluxes (Lines 27–44)

```
do model = 1, 1
  read(in_unit, '(f7.0, f6.2, f6.2)') teff, grav, abund
  print 103, model, teff, grav, abund
```

* Reads line 50 (`5500.  0.00  0.00`) using fixed column widths: 7 chars
  for `teff`, 6 chars for `grav`, 6 chars for `abund`.
* Prints the formatted header using label `103`
  (`Model    1: Teff=  5500. grav=  0.00 Abun=  0.00`).

```
read(in_unit, '(7e11.4)') hnu, cont
print 104
```

* Reads 684 numbers total (all 342 values of `hnu`, immediately followed
  by all 342 values of `cont`) at 7 numbers per line, each 11 characters
  wide  in  scientific  notation  (`7e11.4`).  Since  `684 / 7 = 97.71`,
  this consumes 98 lines.
* Prints the column header `lambda   logFlux    BF` using label 104.

```
do i = 1, 342
  if (hnu(i) <= 0.0) cycle
    f1 = log10(1.19917e18*hnu(i) / wave(i)**2)
  if (cont(i) /= 0.0) then
    f2 = 1.0-hnu(i) / cont(i)
  else
    f2 = 0.0
  end if
  print 101, wave(i), f1, f2
end do
```

* Loops through all 342 wavelengths:
  - `if (hnu(i) <= 0.0) cycle`: Skips wavelengths where flux is zero or
    negative (like the first 39 UV points) so `log10` doesn't fail.
  - `f1 = ...`: Converts Eddington flux $H_{\nu}$ into $\log_{10}(F_\lambda)$.
  - `f2 = ...`: Computes line-blocking fraction $1 - H_\nu / H_{\text{cont}}$,
    safely defaulting to `0.0` if continuum flux `cont(i)` is zero.
  - `print 101, ...`: Outputs wavelength, `logFlux`, and `BF` using format 101.

6. Skipping Stray Line & Reading Table 4 Structure (Lines 47–59)

```
! Skip the stray Model 2 parameter line ("5500.  0.50  0.00") left in 
read(in_unit, '(a)') line
```

* Consumes and discards the extra `5500.  0.50  0.00` line left.

```
do model = 1, 1
  read(in_unit, '(a)') line
  print '(i5, a)', model, line

  num = 45
  do i = 2, num
    read(in_unit, '(a)') line
    print '(a)', line
  end do
end do
```

* Reads the first line of the atmosphere structure (`TEFF 5500. GRAVITY 0.000 LTE`)
  and prints it prefixed with model number 1.
* Loops `i = 2` to `45` (44 remaining lines) to print the rest of Model 1's depth
  layers (`ABUNDANCE SCALE 1.`, `READ DECK6 40...`,  the 40  depth rows, `PRADK`,
  and `BEGIN ITERATION 3 COMPLETED`).

7. Cleanup & Format Definitions (Lines 61–65)

```
  close(in_unit)

  101 format(f9.1, f10.5, f6.3)
  103 format(' Model', i5, ': Teff=', f7.0, ' grav=', f6.2, ' Abun=', f6.2)
  104 format('   lambda   logFlux    BF')

end program
```

* `close(in_unit)`: Closes file unit `10`.
* `101`, `103`, `104`: Non-executable format templates referenced by the print
  statements above.


## Modify program to store these parsed values in arrays or write them into clean, separate `.dat/.csv` files for plotting.

1. **`model1_flux.dat` — Columns**: `lambda`, `logFlux`, `BF` (Table 6 spectrum)
2. **`model1_structure.dat` — Columns**: `RHOX`, `T`, `P`, `XNE`, `ABROSS`,
   `ACCRAD`, `VTURB` (Table 4 depth structure)

```bash
gfortran readflux_data.f90 -o readflux_data
./readflux_data

head -n 10 model1_flux.dat model1_structure.dat
```

Here is a clean Python script (`plot_model1.py`) using `numpy` and
`matplotlib` to plot both `model1_flux.dat` (emergent spectrum and
line-blocking fraction)  and `model1_structure.dat`  (temperature–
mass depth profile).

```bash
python plot_model1.py
```

**What the Plots Highlight**

* **Logarithmic Wavelength Axis (`set_xscale("log")`)**: Because the Kurucz
  grid spans from **92 nm (far-UV)** to **20,000 nm (mid-IR)**, a log scale
  clearly resolves the Balmer jump around **364.6 nm** and  the  blackbody-
  like Rayleigh–Jeans tail in the infrared.
* **Temperature Structure (`T` vs `RHOX`)**:  Shows  the temperature rising
  from $\sim 3,000$ K in the outer photosphere up to $\sim 9,423$ K  in the
  deepest convective layers.

To compare multiple models on the same plot without manually  editing files
in Vim, you can have **Fortran extract any list of model numbers** directly
from  a  full  main  dataset into individual `.dat` files, and then overlay
them in Python.

Step 1: Fortran Extractor for Multiple Models (`extract_models.f90`)

This program reads the full `main` file, extracts **any model numbers you
choose** (for example, Models `1`, `10`, and `25`), and writes
`model_<N>_flux.dat` and `model_<N>_struct.dat` for each one.

```bash
gfortran extract_models.f90 -o extract_models
./extract_models
```

*(Tips:) You can inspect the models index file with `head -n 60 models` or
`grep "5500." models` to pick specific model numbers with matching
$T_{\text{eff}}$ or $\log g$.)*


Step 2: Python Multi-Model Comparison Plot (`compare_models.py`)

This script automatically reads the `# Model ...` header from each `.dat`
file for the legend and plots all selected models together.

To filter models automatically by physical parameters (`Teff`, `log.g`,
`[M/H]`), we can update the Fortran extractor so you define a list of
desired `(Teff, log.g, [M/H])` tuples directly in the code. It will
automatically find every matching model in `main` (and even warn you if
a combination isn't in the grid).

Step 1: Parameter-Based Fortran Extractor (`extract_by_params.f90`)

In the configuration block at the top, just list the `(Teff, log.g, [M/H])`
combinations you want to compare (for example, comparing two solar-
metallicity stars with different temperatures and gravities):

*(Note: Notice that `main` actually has **two** separate grid blocks—Models
1–284 from Kurucz 1979 and Models 285–1200 from the newer unpublished grid.
This  script automatically finds and extracts all matches across both grids
so you can even compare the 1979 vs. newer convective models side by side!)*

Step 2: Auto-Detecting Python Plot Script (`compare_models_params.py`)

`compare_models_params.py` to use glob so you don't even have to type model
IDs in Python—it will automatically plot every `model_*_flux.dat` file that
Fortran just generated:

```
gfortran extract_by_params.f90 -o extract_by_params
./extract_by_params
python compare_models_params.py
```

You can use Fortran 2003's built-in `command_argument_count()` and
`get_command_argument()` intrinsics so you never have to recompile when
switching stars.

Here is the extract_via_params.f90 that accepts one or more (`Teff`, `log.`g,
`[M/H]`) triplets directly from the terminal.

```bash
gfortran extract_via_params.f90 -o extract_via_params

rm -f model_*_flux.dat model_*_struct.dat
./extract_via_params 5500 0.0 0.0  6000 4.0 0.0  8000 4.0 0.0
python compare_models_params.py

```

*(Tip: Remember you can check valid parameter triplets anytime in your `models`
summary file using `grep "6000\." models.`)


You can now run `./extract_via_params_list` --list to display all 1,200 models,
or `./extract_via_params_list --list 6000` to filter the catalog by effective
temperature (`Teff`).

```bash
gfortran extract_via_params_list.f90 -o extract_via_params_list

# List all models with Teff = 6000 K
./extract_via_params_list --list 6000

# Or list every model in the catalog
./extract_via_params_list --list | less
```

**How It Parses models**

It uses the exact byte-by-byte column layout documented in your `ReadMe`
(`1x, i4, 2x, f6.0, 2x, f5.2, 2x, f5.2`) so `Model`, `Teff`, `log.g`, and
`log.Ab` align cleanly without reading the massive 14 MB main file when you
just want to browse the grid.


Here is the `extract_params.f90` supporting optional `--list` filtering across
all three parameters (`Teff`, `log.g`, and `[M/H]`), plus wildcard support
(`*` or `any`) if you want to skip filtering on an earlier parameter (for
example, listing all models with `[M/H] = -1.0` regardless of `Teff` or `log.g`).

```

gfortran extract_params.f90 -o extract_params

# Filter by Teff and log.g (shows all metallicities at 6000 K, log g = 4.0)
./extract_params --list 6000 4.0

# Filter by all three parameters (Teff = 6000, log.g = 4.0, [M/H] = 0.0)
./extract_params --list 6000 4.0 0.0

# Use 'any' (or '*') to filter only by log.g and [M/H] across all temperatures
./extract_params --list any 4.0 -1.0
```

Here is the `extract_by_models.f90` with `--pub` (published 1979 models `1–284`)
and `--new` (unpublished/newer models `285–1200`) range filtering added to `--list`
mode—working seamlessly alongside `Teff`, `log.g`, and `[M/H]` filters in any order
after `--list`.

```
gfortran extract_by_models.f90 -o extract_by_models

# List only published 1979 models (1–284) with Teff = 6000 K
./extract_by_models --list --pub 6000

# List only newer models (285–1200) with Teff = 6000 K, log.g = 4.0
./extract_by_models --list --new 6000 4.0

# List all newer models with log.g = 4.0 and [M/H] = -1.0
./extract_by_models --list --new any 4.0 -1.0

```

* **Grid Origin Column**: The output table now includes a **Grid** column labeling
  each match as `1979 (pub)` (models 1–284) or `New` (models 285–1200).
* **Flexible Flag Placement**: You can put `--pub` or `--new` immediately after
  `--list` or at the end of the command (`./extract_by_models --list 6000 --pub`
  works too).

Here is the `extract_by_models_pub.f90` that supports `--pub` (models `1–284`) and
`--new` (models `285–1200`) in both `--list` mode and extraction mode.

When you run `./extract_by_models_pub --new 6000 4.0 0.0`, it will skip the 1979
duplicate (`1–284`) and extract only the newer convective model (`285–1200`).

```bash
gfortran extract_by_models_pub.f90 -o extract_by_models-pub

# Extract ONLY the newer convective model for (6000 K, log.g = 4.0, [M/H] = 0.0)
rm -f model_*_flux.dat model_*_struct.dat
./extract_by_models_pub --new 6000 4.0 0.0
python compare_models_params.py
```

Create `plot_stars.sh` that automatically removes old `.dat` files, runs
`./extract_by_models_pub`, and opens `compare_models_params.py` in a
single command.

Here is `plot_stars.sh`, a clean shell wrapper that passes `--list`
queries straight through, or—when extracting models—cleans up old `.dat`
files, runs `./extract_by_models_pub`, and opens `compare_models_params.py`
automatically.

```
#!/usr/bin/env bash
set -euo pipefail

# If asking for --list / -l or no arguments, just run extract_by_params without deleting .dat files
if [[ $# -eq 0 ]] || [[ " $* " == *" --list "* ]] || [[ " $* " == *" -l "* ]]; then
  ./extract_by_models_pub "$@"
  exit 0
fi

# Clean previous extracted files, extract new targets, and launch Matplotlib plot
rm -f model_*_flux.dat model_*_struct.dat
./extract_by_models_pub "$@"
python compare_models_params.py
```

```bash
# Browse the grid (passes straight to --list)
./plot_stars.sh --list --new 6000

# Extract and plot in one command
./plot_stars.sh --new 6000 4.0 0.0  8000 4.0 0.0
```

**How It Works**

* `set -euo pipefail`: Stops immediately if `./extract_by_models_pub` finds
  zero matching models or encounters invalid arguments, preventing
  `compare_models_params.py` from running on empty results.
* Smart `--list` Handling: Detects `--list` or `-l` anywhere in arguments
  so browsing the catalog won't wipe out currently extracted `.dat` files.


Here is `compare_models_zoom.py` with a dedicated Optical-Band Zoom  panel
(`300–700 nm`) added on a linear wavelength scale, making it easy  to
inspect the Balmer jump ($\sim 364.6$ nm) and Balmer absorption lines
($H\alpha$ at 656.3 nm, $H\beta$ at 486.1 nm, $H\gamma$  at 434.0 nm,
$H\delta$ at 410.2 nm).

```
./plot_stars.sh --new 5500 4.0 0.0  6500 4.0 0.0  8500 4.0 0.0
```

**What's New in the Plot**

* **$2\times2$ Layout**: Places the full log-scale spectrum side by side
  with the linear `300–700 nm` optical zoom.
* **Balmer Reference Markers**: Automatically marks the Balmer Jump
  (`364.6 nm`) and $H\alpha$, $H\beta$, $H\gamma$, $H\delta$ absorption
  dips so you can directly see how hydrogen absorption peaks around A-type
  stars ($\sim 8500–9500$ K) and weakens in cooler stars (5500 K).

To show the unblanketed continuum (`CONT`) alongside the emergent flux
(`HNU`), we will add a fourth column (`logCont`) to the `.dat` files in
`extract_by_models_cont.f90` and overlay it as a dashed curve (with light
shading in between) in `compare_models_cont.py`.

```
gfortran extract_by_models_cont.f90 -o extract_by_models_cont
./plot_stars.sh --new 5500 4.0 0.0  8500 4.0 0.0
```

You can do both at once by adding a synthetic Johnson `U−B` and `B−V`
photometry module to `compare_models_metallicity.py` and running a
metallicity sequence at fixed temperature and gravity (e.g.,
`Teff = 6000 K`, `log.g = 4.0 across [M/H] = 0.0`,` -1.0`, `-2.0`).

1. First, Verify Available Metallicities at `Teff = 6000 K`, `log.g = 4.0`

Use `--list` flag to see which `[M/H]` values exist in the `--new` grid
for a Sun-like dwarf:

```
./plot_stars.sh --list --new 6000 4.0
```

2. `compare_models_metallicity.py` (with Synthetic `U−B` & `B−V` Colors)

This script integrates each model's emergent flux ($F_{\lambda}$) through
the Bessell (1990) Johnson `U`, `B`, `V` filter response curves, calibrates
zero-points using Vega (`Teff = 9500 K`, `log.g = 4.0`, `[M/H] = 0.0`,
where `U−B \approx 0.00` and `B−V \approx 0.00`), prints a clean color
table in your terminal, and annotates the colors directly on the plot.

3. Run the Metallicity Comparison

Once you have applied the 4-column `logCont` edit in `extract_by_models_cont.f90`
and compiled it, run:

```
./plot_stars.sh --new 6000 4.0 0.0  6000 4.0 -1.0  6000 4.0 -2.0
```

**Physical Effects You Will See**

* UV Excess ($\delta$(U−B)): Metal-poor stars ([M/H] = -1.0, -2.0) have far
  weaker iron-peak absorption lines in the `300–400 nm` `U`  band, boosting
  their `U`-band flux and making `U−B` noticeably bluer (more negative).
* Backwarming: Because metal lines trap fewer photons  in  the outer layers
  of metal-poor  atmospheres,  the  photosphere  cools  slightly at shallow
  `RHOX` while requiring lower gas pressure (`P`) at a given mass depth.

To  generate  a  full  two-color diagram (`U−B` vs. `B−V`) across a grid of
temperatures (`4000 K`  to  `10,000 K`)  and metallicities without creating
hundreds of individual `.dat` files,  we can write a fast Fortran extractor
that computes `U−B` and `B−V` directly for every matching model and outputs
a single clean table (`ubv_grid.dat`), followed  by a Python script to plot
the color tracks.

Step 1: Fast Fortran UBV Grid Calculator (`compute_ubv_grid.f90`)

This program reads `main`, filters for main-sequence dwarfs (`log.g = 4.0`,
`4000 K <= Teff <= 10,000 K`) in the newer  grid  (`--new`  by  default, or
`--pub`), calibrates the Vega zero-point automatically against the (`9500 K`,
`log.g = 4.0`, `[M/H] = 0.0`) model, and `writes ubv_grid.dat`.

Step 2: Python Two-Color Diagram (`plot_two_color.py`)

This script plots `U−B`  vs. `B−V`  with  the  astronomical  convention  of
inverted  `U−B`  on  the  y-axis  (bluer/more  negative  `U−B` at the top),
grouping  curves  by  metallicity  (`[M/H]`)  and  annotating  temperature
milestones (`4000 K` to `10,000 K`).

```
gfortran compute_ubv_grid.f90 -o compute_ubv_grid
./compute_ubv_grid
```

**Key Features to Look For in the Diagram**

* The `UV`-Excess Arch ($B−V \approx 0.4$ to `0.9`, `5000–6500 K`): Metal-
  poor  tracks  (`[M/H] = -1.0, -2.0`) arch  sharply upward (more negative
  `U−B`) above the solar curve (`[M/H] = 0.0`) because  reduced  iron-peak
  line blanketing frees `U`-band flux.
* The Balmer Dip ($B−V \approx 0.0$ to `0.2`, `8000–9500 K`):
  All metallicity tracks converge near ($B−V \approx 0.0$, $U−B \approx 0.0$)
  around A0 stars (`9500 K`), where hydrogen Balmer absorption dominates over
  metal lines.


To compare surface gravity effects alongside metallicity tracks, we can
expand `compute_ubv_grid.f90` so it exports all gravities (`log.g`) and
metallicities (`[M/H]`) between `4000 K` and `10,000 K` into `ubv_grid.dat`,
and then render a side-by-side two-panel diagram in `plot_two_color.py`:

* Left Panel: Metallicity effects (`[M/H]` tracks at fixed `log.g = 4.0`).
* Right Panel: Surface gravity effects (`log.g` tracks from supergiants/giants
  `log.g = 1.5` to main-sequence dwarfs `log.g = 4.5` at fixed solar
  metallicity `[M/H] = 0.0`).

Step 1: `compute_ubv_grid_gravity.f90` to Export All Gravities & Metallicities

`compute_ubv_grid_gravity.f90` (the `if (abs(grav - 4.0) < 0.01 ...`) filter)
with the broader temperature filter below so every `log.g` and `[M/H]`
combination in `4000–10,000 K` is written to `ubv_grid.dat`:

```
gfortran compute_ubv_grid_gravity.f90 -o compute_ubv_grid_gravity
./compute_ubv_grid_gravity
```

Step 2: Side-by-Side Python Two-Color Diagram (`plot_two_color_gravity.py`)

This `plot_two_color_gravity.py` plots the Metallicity Grid (`log.g = 4.0`) on
the left and the Surface Gravity Grid (`[M/H] = 0.0`, comparing `log.g = 1.5`
giants through `log.g = 4.5` dwarfs) on the right, using shared axes so you
can directly compare the magnitudes of both effects.

```
python plot_two_color_gravity.py
```

**Physical Physics Highlighted in the Right Panel**

* Balmer Jump Gravity Sensitivity (`7000–9500 K`, $B−V \approx 0.0$ to
  `0.3`): Lower surface gravity (`log.g = 1.5` giants) lowers the
  atmospheric electron pressure ($P_{e}$), which reduces $H^{-}$
  continuous opacity relative to neutral hydrogen Balmer bound-free opacity.
  This deepens the Balmer jump at `364.6 nm`, suppressing `U`-band flux and
  pulling the giant curve sharply downward (redder `U−B`) relative to
  `log.g = 4.5` dwarfs.
* Cool Giant  vs.  Dwarf Crossover (`4500–5500 K`): At cooler temperatures,
  lower pressure in giants  reduces collision-induced broadening and alters
  $H^{-}$ vs. Rayleigh scattering, shifting `U−B` in the opposite direction
  compared to A/F stars.

Here  is  `plot_two_color_vectors.py`  script  with  interstellar  reddening
vectors $\left(E\left(U-B\right)/E\left(B-V\right)\approx 0.72\right)$ drawn
on both panels.

It adds a helper function `draw_reddening_vector()` that places standard
$E\left(B-V\right) = 0.25 mag$ arrows from key points along the main sequence
(such as an A0V star at `9500 K` and a G0V solar-type star at $6000 K$ plus
a labeled reference arrow in the upper-right corner.

```
python plot_two_color_vectors.py
```

**Astrophysical Takeaway Shown by the Arrows**

* Breaking Degeneracies (The Q-Method): Notice how the crimson reddening
  arrows $(E(U-B)/E(B-V)=0.72)$  cut at  a steep angle across the curved
  Balmer-jump "knee" between 700 K  and 10,000 K. Projecting an observed
  star backward along  this  vector  onto the intrinsic unreddened locus
  recovers both its color excess  E(B-V)  and  its  spectral  type  (the
  classic Johnson & Morgan $Q=(U-B)-0.72(B-V)$ reddening-free index).
* UV-Excess Ambiguity in F/G Stars: Around 6000K (B - V $\approx 0.55$),
  a  reddened  metal-poor  star shifted down-and-right along the crimson
  vector can land right on top of an  unreddened solar-metallicity star—
  demonstrating  why independent  extinction estimates are critical when
  measuring photometric metallicities $\delta (U-B)$.

Here is `plot_q_index.py`, which computes the Johnson & Morgan reddening-
free index $Q = (U - B) - 0.72(B - V)$ from  your ubv_grid.dat table and
plots Q versus $T_{\text{eff}}$ across both metallicity (left panel) and
surface gravity (right panel).

Run it: `python plot_q_index.py`

**What the Q vs. $T_{\text{eff}}$ Curves Reveal**

1. Why Q Works Best for Hot Stars $\left(T_{\text{eff}}\ge9500K\right)$:
   Above the Balmer maximum ($\sim 9500 K$, moving toward B-type stars),
   all metallicity tracks collapse onto a single curve and $Q$  changes
   monotonically with temperature—which is why the Q-method is a classic
   dust-free thermometer for O/B stars
   (if you extend `compute_ubv_grid_gravity.f90` up to $30,000 K$,  $Q$
   drops steeply down to $\approx -0.9$).
2. The Two-Valued Degeneracy Around $9500 K$: Because $Q$ reaches a
   turnaround peak (minimum negative value, $Q \approx 0.0$) near
   $9500 K$ where hydrogen Balmer absorption peaks, a single $Q$ value
   near $-0.1$ can correspond to either a hot late-B star ($\sim 11,000 K$)
   or a cooler A/F star ($\sim 7500 K$).
3. Why $Q$ Measures Metallicity in F/G Dwarfs ($5000–7000 K$): In the
   shaded yellow zone, $Q$ is nearly flat with temperature for a fixed
   metallicity, while shifting vertically by $\sim 0.15–0.25$ mag
   between `[M/H] = 0.0` and `[M/H] = -2.0`—making $Q$ a dust-independent
   metallicity indicator for solar-type dwarfs.


To extend the grid up to $35,000 K$ (capturing the full $O/B$-star branch
where $Q$ becomes a clean, monotonic thermometer), update the upper
temperature bound in `compute_ubv_grid_gravity.f90` and adjust the axis/
annotation limits in `plot_q_index.py`.

```fortran
! Keep all gravities and metallicities from 4000 K to 35000 K
    if (teff >= 4000.0 .and. teff <= 35000.0) then
      n_saved = n_saved + 1
      m_id(n_saved)     = model
      m_teff(n_saved)   = teff
      m_grav(n_saved)   = grav
      m_abund(n_saved)  = abund
      m_raw_ub(n_saved) = raw_ub
      m_raw_bv(n_saved) = raw_bv
    end if

! And at the bottom of the main program:
print '(a, i0, a)', 'Wrote ', n_saved, ' models (4000-35000 K) to ubv_grid.dat'
```

```bash
gfortran compute_ubv_grid_gravity.f90 -o compute_ubv_grid_gravity
./compute_ubv_grid_gravity

```

Here is `plot_q_index_full_range.py` with a logarithmic $T_{\text{eff}}$
axis (which prevents the cool 4,000–10,000 K stars from getting squashed
on the left while cleanly displaying the steep B-star branch up to
35,000 K) and updated annotation positions:
`python plot_q_index_full_range.py`


**Two Key Physical Features You Will See**

* The Monotonic  B-Star  Thermometer (`10,000 K` to `35,000 K`):  In the
  shaded blue region on the right of  each panel, all metallicity tracks
  merge tightly together  and  Q climbs steadily from $Q \approx 0.0$ at
  `10,000 K` up to $Q \approx -0.90$ at `35,000 K`. That is why Johnson's
  Q-method works reliably for star clusters containing O and B stars.
* The Eddington Limit on the Gravity Panel: Notice in the right-hand panel
  that the low-gravity `log.g = 1.5` track stops around `12,000 K`—above
  that temperature, radiation pressure in a low-gravity envelope exceeds
  inward gravity $(g_{\text{rad}}> g)$, so hydrostatic equilibrium cannot
  exist.

Here is `plot_two_color_extended.py` tailored for your extended 4,000–
35,000 K `ubv_grid.dat` table so you can see the full "S-shaped" main
sequence extending up into the hot O/B-star branch
($B−V \approx −0.30, U−B \approx −1.15$).

*(Make sure you've already compiled and run the updated `compute_ubv_grid_gravity.f90`
with `teff <= 35000.0` so `ubv_grid.dat` contains the hot models.)*

```bash
python plot_two_color_extended.py
```

**What the Full "S-Curve" Shows**

* Upper-Left  O/B  Branch  (`35,000 K` → `10,000 K`):  Starts  near
  ($B−V \approx −0.30, U−B \approx −1.15$) and drops steeply down-and-
  right  as  hydrogen neutral  opacity builds up toward A0V (`9,500 K`).
  Notice how the reddening arrow at `20,000 K` cuts nearly perpendicular
  to this branch—making dereddening unambiguous for O/B stars.
* The Balmer-Jump Inflection (`9,500 K` → `6,500 K`): The curve bends
  sharply to the right because `U−B` stops reddening as fast once the
  Balmer jump weakens, creating the classic "S" bend.
* Lower-Right F/G/K Branch (`6,500 K` → `4,000 K`): Sweeps downward to
  ($B−V \approx +1.35, U−B \approx +1.25$) as metal-line blanketing and
  molecular bands (`CH`, `CN`) absorb heavily in `U` and `B`.


Here is deredden_star.py, a photometric solver that takes any observed
$\left(B-V\right)_{\text{obs}}$ and $\left{U-B\right)_{\text{obs}}$
colors on the command line, traces the interstellar reddening vector
($E(U-B) / E(B-V) = 0.72$) backward to find every intersection with
your Kurucz main-sequence grid (`ubv_grid.dat`), prints all physically
valid solutions ($E(B-V) \ge 0$), and plots the dereddening path
directly onto the two-color diagram.

1. A Heavily Reddened B-Type Star (Single Unique Solution):
`python deredden_star.py 0.15 -0.45`

*(Intersects the hot branch once around $T_{\text{eff}}$ with
$E(B-V) \approx 0.36$ mag.)*

2. A Reddened Star Crossing the Balmer "S-Bend" (Multiple Solutions):

```
python deredden_star.py 0.35 0.15
```

*(Because the reddening vector cuts across the S-curve bend twice or
three times, the solver automatically flags all possible
temperatures—for example, a reddened late-B star vs. a lightly reddened
A/F star.)*

3. Custom Gravity or Metal-Poor Star ($[M/H] = -1.0$):

```
python deredden_star.py 0.65 0.02 4.0 -1.0
```

Here is `cluster_cmd_solver.py`, which batch-processes an observed open
cluster catalog (`V`, `B-V`, `U-B`), computes each star's reddening E(B-V)
and intrinsic temperature $T_{\text{eff}}$ by projecting onto your Kurucz
grid (`ubv_grid.dat`), resolves multi-branch ambiguities using cluster
membership/bright-end heuristics, and generates a 3-panel diagnostic figure:

1. Cluster Two-Color Diagram (`U-B` vs. `B-V`): Shows observed stars, the
   shifted reddened Kurucz main sequence, and mean cluster $E(B-V) \pm \sigma$.
2. Observed vs. Dereddened Color–Magnitude Diagram (`V` vs. `B-V`): Compares
   raw photometry against extinction-corrected $V_0$ vs. $(B-V)_0$ overlaid
   with a Zero-Age Main Sequence (ZAMS) luminosity calibration.
3. Turnoff Temperature & Distance Modulus Fit: Identifies the hottest main-
   sequence turnoff stars $\left(T_{\text{eff,TO}}\right)$ to estimate the
   cluster's main-sequence turnoff age:
   $\left(\tau_{\text{TO}}\infty M^{-2.5}_{\text{TO}}\right)$

```
compare_models_metallicity.py
```

1. Test immediately with the built-in synthetic open cluster:
   `python cluster_cmd_solver.py`

2. Run on your own cluster photometry file (formatted as whitespace-
   separated columns ID V_obs B-V_obs U-B_obs, optionally specifying log.g and [M/H]):

```
python cluster_cmd_solver.py sample_cluster.dat 4.0 0.0
```

**Outputs Generated**

* `cluster_dereddened.dat`: Star-by-star table containing `V_0`, `(B-V)_0`,
  `(U-B)_0, individual E(B-V)`, and interpolated `Teff [K]`.
* `cluster_cmd_analysis.png`: Side-by-side two-color reddening fit,
  dereddened Color–Magnitude Diagram, and HR-diagram turnoff age estimate.


Refine the ZAMS luminosity curve (`ZAMS_MV`) by computing bolometric
luminosities directly from your Kurucz models instead of an empirical
lookup table.


To replace the empirical `ZAMS_MV` lookup table with physical luminosities
computed directly from Kurucz spectra, we will integrate the full emergent
spectrum (`22.9 nm` to `20,000 nm`) in `compute_ubv_grid_gravity.f90` to
obtain each model's exact Bolometric Correction (`BC_V`), and then combine
`BC_V` with main-sequence stellar structure scaling
$\left(L\infty^4_{\text{eff}}R^2\right)$ in `cluster_cmd_solver.py` to derive
$M_{\text{V}}$directly from the Kurucz grid.

Step 1: Add Bolometric Correction (BC_V) to `compute_ubv_bolometric.f90`

In `compute_ubv_bolometric.f90`, we integrate the total bolometric flux
$F_{\text{bol}}=\int^{\infty}_{0} F_{\lambda d\lambda}$ alongside the V-band flux
$F_{\text{V}}$, calibrate the zero-point on the solar Kurucz model
(`Teff = 5770 K` or `5500/6000 K` interpolated so $BC_{V,\odot}=-0.07 mag$),
and append `BC_V` as column 7 of `ubv_grid.dat`.

```bash
gfortran compute_ubv_bolometric.f90 -o compute_ubv_bolometric
./compute_ubv_grid
```

Step 2: Update `cluster_cmd_solver_bolometric.py` to Compute
$M_{\text{V}}$ from Kurucz $BC_{\text{V}}$ & Stellar Physics

Instead of a hardcoded `ZAMS_MV` table, `cluster_cmd_solver_bolometric.py`
now computes $M_{\text{V}}\left(T_{\text{eff}},\log g, \left[M/H\right]\right)$
directly from the Stefan–Boltzmann law
$\left(L/L_{\odot}=\left(R/R_{\odot}\right)^2\left(T_{\text{eff}}/T_{\text{eff},\odot}\right)^4\right)$,
the main-sequence mass–radius relation
$\left(R/R_{\odot}=\left(M/M_{\odot}\right)^{0.8} \ \text{with} \ g=\frac{GM}{R^2}\right)$,
and the Kurucz model's own bolometric correction $BC_{\text{V}}$:

$$
M_{\text{bol}}=M_{\text{bol},\odot} - 2.5 \log_{10} \left(\frac{L}{L_{\odot}}\right), \ M_{\text{V}}=M_{\text{bol}} - BC_{\text{V}}^{\text{Kurucz}}
$$

Run & Verify:

```bash
rm -f sample_cluster.dat
python cluster_cmd_solver.py
```
Because $BC_{\text{V}}$ becomes large and negative for both hot O/B stars
(heavy UV flux) and cool K/M stars (heavy IR flux), computing $BC_{\text{V}}$
directly from the Kurucz spectra automatically reproduces the steep curvature
of the ZAMS at both ends of the Color–Magnitude Diagram.

Here is `export_reference_table.py`, which reads your calibrated Kurucz grid
(`ubv_grid.dat`) and generates a clean O9V–K7V main-sequence reference table
in both Markdown (`kurucz_ubv_reference.md`) and ASCII/comment-headed `.dat`
(`kurucz_ubv_reference.dat`) formats—complete with spectral types,
$T_{\text{eff}}, \left(B-V\right)_0, \left(U-B\right)_0$,
reddening-free Q, bolometric correction $BC_{\text{V}}$ and absolute
magnitude $M_{text{V}}$: `export_reference_table.py`

Run It:

```
# Generate solar-metallicity dwarf table (default log.g=4.0, [M/H]=0.0)
python export_reference_table.py

# Or generate for a metal-poor population ([M/H] = -1.0)
python export_reference_table.py 4.0 -1.0
```
output:

##### Kurucz Synthetic Main-Sequence Reference Table (`log.g = 4.0`, `[M/H] = +0.0`)

| SpT | Teff [K] | (B−V)₀ | (U−B)₀ | Q | BC_V | M_V (ZAMS) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **A5V** | 8,200 | +0.183 | -0.155 | -0.286 | +0.047 | +1.92 |
| **A7V** | 7,800 | +0.246 | -0.189 | -0.365 | +0.061 | +2.12 |
| **F0V** | 7,200 | +0.340 | -0.260 | -0.505 | +0.051 | +2.48 |
| **F2V** | 6,800 | +0.410 | -0.300 | -0.595 | +0.030 | +2.74 |
| **F5V** | 6,440 | +0.480 | -0.320 | -0.665 | +0.004 | +3.01 |
| **F8V** | 6,200 | +0.532 | -0.308 | -0.691 | -0.022 | +3.20 |
| **G0V** | 5,930 | +0.594 | -0.281 | -0.709 | -0.056 | +3.42 |
| **G2V** | 5,772 | +0.636 | -0.243 | -0.700 | -0.083 | +3.57 |
| **G5V** | 5,660 | +0.665 | -0.215 | -0.694 | -0.103 | +3.67 |

Saved reference tables to kurucz_ubv_reference.dat and kurucz_ubv_reference.md

It provides a formatted main-sequence reference table spanning spectral
types O9V through K7V (4,050 K to 33,000 K) at solar metallicity
$\left(\left[M/H\right]=0.0\right)$, listing effective temperatures
$T_{\text{eff}}$, intrinsic Johnson colors
$\left(B-V\right)_0 \ \text{and} \ \left(U-B\right)_0$, the reddening-free
Q index, bolometric corrections $\left(BC_{\text{V}}\right)$, and ZAMS
absolute visual magnitudes $\left(M_{\text{V}}\right)$.

**Generate a matching giant-branch (log.g = 1.5 or 2.0) or metal-poor
([M/H] = -1.0) reference table**

* `kurucz_ubv_giants_logg2.md`: Luminosity Class III giant-branch reference
  table (A0III–K5III, 4,000–9,500 K) evaluated at $\log g =2.0$, and
  $\left[M/H\right]=0.0$ listing intrinsic $\left(B-V\right)_0$,
  $\left(U-B\right)_0$, the reddening-free $Q$ index, bolometric corrections
  $\left(BC_\text{V}\right)$, and absolute visual magnitudes
  $\left(M_{\text{V}}\right)$ scaled for a representative $2M_{\odot}$ giant.
* `kurucz_ubv_metalpoor_mh-1.md`:
Metal-poor main-sequence reference table (O9V–K7V, 4,050–33,000 K) at
$\log g= 4.0$ and $\left[M/H\right]=-1.0$, highlighting the ultraviolet
excess $\delta\left(U-B\right)$ and blueward $\left(B-V\right)_0$ shifts
caused by reduced metal-line blanketing.

Here is the updated `export_reference_table.py` script. It automatically
detects whether you requested a dwarf $\left(\log g \ge 3.5, \ \text{Class} \ V\right)$
or a giant $\left(\log g < 3.5, \ \text{Class III}\right)$ model from
`ubv_grid.dat`, switches to the appropriate MK spectral type table
(`O9V–K7V` vs. `A0III–K5III`), and lets you pass a custom stellar mass
(`mass_msun`) on the command line for giant-branch $M_{\text{V}$ scaling.

```bash
# 1. Standard 2.0 M_sun giant branch at log.g = 2.0, solar metallicity
python export_reference_table_updated.py 2.0 0.0 2.0

# 2. Bright 4.0 M_sun giant branch at log.g = 1.5, solar metallicity
python export_reference_table_updated.py 1.5 0.0 4.0

# 3. Old metal-poor 0.85 M_sun globular-cluster red giants at log.g = 2.0, [M/H] = -1.5
python export_reference_table_updated.py 2.0 -1.5 0.85
```

output:

##### Kurucz Giant-Branch Reference Table (`log.g = 2.0`, `[M/H] = +0.0`, `M = 2.0 M☉`)

| SpT | Teff [K] | (B−V)₀ | (U−B)₀ | Q | BC_V | M_V (2.0 M_sun) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **A5III** | 8,150 | +0.063 | -0.018 | -0.064 | +0.081 | -3.69 |
| **A7III** | 7,750 | +0.118 | +0.045 | -0.039 | +0.114 | -3.50 |
| **F0III** | 7,150 | +0.247 | +0.060 | -0.118 | +0.123 | -3.16 |
| **F2III** | 6,800 | +0.340 | +0.031 | -0.214 | +0.105 | -2.93 |
| **F5III** | 6,450 | +0.437 | -0.006 | -0.321 | +0.075 | -2.66 |
| **F8III** | 6,150 | +0.523 | -0.027 | -0.404 | +0.031 | -2.42 |
| **G0III** | 5,850 | +0.612 | -0.029 | -0.469 | -0.023 | -2.14 |
| **G2III** | 5,650 | +0.673 | -0.016 | -0.501 | -0.066 | -1.95 |

Saved reference tables to kurucz_giants_logg2.0_mh+0.0_m2.0.dat and kurucz_giants_logg2.0_mh+0.0_m2.0.md

##### Kurucz Giant-Branch Reference Table (`log.g = 1.5`, `[M/H] = +0.0`, `M = 4.0 M☉`)

| SpT | Teff [K] | (B−V)₀ | (U−B)₀ | Q | BC_V | M_V (4.0 M_sun) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **A5III** | 8,150 | +0.060 | -0.058 | -0.101 | +0.078 | -5.69 |
| **A7III** | 7,750 | +0.101 | +0.036 | -0.037 | +0.117 | -5.51 |
| **F0III** | 7,150 | +0.214 | +0.106 | -0.048 | +0.131 | -5.17 |
| **F2III** | 6,800 | +0.312 | +0.097 | -0.128 | +0.117 | -4.94 |
| **F5III** | 6,450 | +0.426 | +0.069 | -0.238 | +0.091 | -4.68 |
| **F8III** | 6,150 | +0.521 | +0.051 | -0.324 | +0.048 | -4.43 |
| **G0III** | 5,850 | +0.618 | +0.052 | -0.393 | -0.008 | -4.16 |
| **G2III** | 5,650 | +0.685 | +0.063 | -0.430 | -0.053 | -3.97 |

Saved reference tables to kurucz_giants_logg1.5_mh+0.0_m4.0.dat and kurucz_giants_logg1.5_mh+0.0_m4.0.md

##### Kurucz Giant-Branch Reference Table (`log.g = 2.0`, `[M/H] = -1.5`, `M = 0.8 M☉`)

| SpT | Teff [K] | (B−V)₀ | (U−B)₀ | Q | BC_V | M_V (0.8 M_sun) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **A5III** | 8,150 | +0.045 | -0.015 | -0.047 | +0.026 | -2.70 |
| **A7III** | 7,750 | +0.088 | +0.026 | -0.037 | +0.058 | -2.52 |
| **F0III** | 7,150 | +0.200 | -0.001 | -0.145 | +0.065 | -2.17 |
| **F2III** | 6,800 | +0.277 | -0.056 | -0.256 | +0.044 | -1.93 |
| **F5III** | 6,450 | +0.355 | -0.121 | -0.376 | +0.009 | -1.67 |
| **F8III** | 6,150 | +0.426 | -0.173 | -0.480 | -0.033 | -1.42 |
| **G0III** | 5,850 | +0.504 | -0.210 | -0.573 | -0.082 | -1.16 |
| **G2III** | 5,650 | +0.561 | -0.224 | -0.628 | -0.120 | -0.97 |

Saved reference tables to kurucz_giants_logg2.0_mh-1.5_m0.8.dat and kurucz_giants_logg2.0_mh-1.5_m0.8.md

**How It Works**

* Automatic Luminosity Class Switch: Whenever $\log g < 3.5$, the script
  automatically switches from `MK_DWARFS` (`O9V–K7V`) to `MK_GIANTS`
  (`A0III–K5III`), skips any hot spectral types above the model grid's
  Eddington limit (`t_grid.max()`), and applies $R = \sqrt{GM/g}$ using
  custom `mass_msun`.
* Unique Output Filenames: Encodes $\log g$, `[M/H]`, and `mass_msun` into
  the output filenames (e.g., `kurucz_giants_logg2.0_mh+0.0_m2.0.dat` and
  `.md`) so generating multiple tables never overwrites previous ones.

Here is the `cluster_cmd_solver_bolometric_updated.py` that overlays both
the dwarf ZAMS $\left(\log g = 4.0\right)$ and the giant branch
($\log g = 2.0$, scaled to the cluster's turnoff mass $M_{\text{TO}}$)
across all three panels, and automatically flags candidate evolved red
giants that sit well above the main sequence in the red color regime.

**What Changed in `cluster_cmd_solver_bolometric.py`**

1. Self-Consistent Giant Mass Scaling: Uses the cluster's fitted main-
   sequence turnoff mass ($M_{\text{TO}}$) to compute the giant-branch
   $M_{\text{V}}$ curve at $\log g = 2.0$ directly from the Kurucz
   $BC_{\text{V}}$ values.
2. Automatic Giant Candidate Classification: Identifies stars that sit
   at least 1.2 mag brighter than the ZAMS at redder colors
   ($\left(B-V\right)_0 > 0.45$, below the turnoff temperature),
   re-solves their intrinsic colors and $T_{\text{eff}}$ along the
   $\log g = 2.0$ giant locus, and marks them with diamond symbols (◆)
   on the plots and a `Class` (`MS` vs. `Giant`) column in
   `cluster_dereddened.dat`.
3. Sample Cluster Upgrade: `create_sample_cluster()` now includes 5
   evolved red-clump / red-giant members alongside the 65 main-sequence
   stars so you can test giant classification immediately.

Run & Test on the Updated Synthetic Cluster:

```
# Regenerate sample_cluster.dat so it includes the 5 evolved red giants
rm -f sample_cluster.dat
python cluster_cmd_solver_bolometric_updated.py
```

*You can also customize the giant gravity on the command line:
`python cluster_cmd_solver_bolometric_updated.py my_cluster.dat 4.0 0.0 1.5`*

Filter out foreground/background field interlopers in
`cluster_cmd_solver_mad.py` using each star's individual E(B-V) deviation
from the cluster mean before plotting.

Here is the complete, `cluster_cmd_solver_mad.py` with $3\sigma$ reddening
interloper rejection built in.

It uses robust median and MAD (Median Absolute Deviation) statistics on
each star's individual E(B-V) to flag foreground stars (much lower
reddening) and background stars (much higher reddening) before fitting
the cluster's distance modulus, turnoff temperature, and age—and plots
rejected field stars as gray $\times$ markers across all three panels.

Run & Verify:

```bash
rm -f sample_cluster.dat
python cluster_cmd_solver_mad.py
```

In `cluster_dereddened.dat`, every star now carries a `Class` tag (`MS`,
`Giant`, or `Field`), and the distance modulus and turnoff age calculations
are protected against skew from unassociated field stars.

Add a CMD vertical-offset filter (rejecting stars that pass the E(B−V)
check but sit far below the ZAMS): `cluster_cmd_solver_mad_updated.py`

Here is `cluster_cmd_solver_mad_updated.py` with a two-stage interloper
filter:

1. Reddening Filter ($\pm 3\sigma$ MAD in E(B-V)): Rejects foreground/
   background stars with anomalous dust extinction (`is_ebv_outlier`).
2. CMD Vertical-Offset Filter (`ZAMS_BELOW_CUT = 0.65 mag`): Checks each
   star's vertical offset below the fitted ZAMS ridge line
   $\Delta V_{0} = V_{0, \text{star}} - \left[M_{V,\text{ZAMS}}+(m-M)_0\right]$.
   Any star sitting more than `0.65 mag` fainter (below) the ZAMS—such
   as distant background dwarfs along a low-extinction sightline or
   metal-poor halo subdwarfs—is flagged as a field interloper (`Field_CMD`)
   before computing the final cluster reddening, distance modulus, and turnoff
   age.

*(Note: Equal-mass unresolved binaries sit up to `0.75 mag` above (brighter
than) the ZAMS, so the cut is intentionally asymmetric—allowing binaries
above the sequence while clipping faint objects below it.)*

Run & Test:

```bash
rm -f sample_cluster.dat
python cluster_cmd_solver_mad_updated.py
```

In Panel 2, the dotted brown line (`Sub-ZAMS Cutoff +0.65 mag`) marks the
lower boundary of the cluster main sequence, separating true cluster dwarfs
(and equal-mass binaries above the ZAMS) from faint background/subdwarf
interlopers (▼) below it.

```
# Automatically uses longtable when > 45 rows (e.g., all 82 stars in cluster_dereddened.dat)
python export_cluster_latex.py

# Automatically uses compact tabular when <= 45 rows (e.g., --top 30)
python export_cluster_latex.py --top 30 --out cluster_short.tex

# Generate the standalone LaTeX report
python export_cluster_latex.py --standalone --out cluster_report.tex

# Compile twice with pdflatex (required so longtable column widths align across page breaks)
pdflatex cluster_report.tex
pdflatex cluster_report.tex
```

```
python export_cluster_latex_graphicx.py --standalone --out cluster_report.tex
pdflatex cluster_report.tex
pdflatex cluster_report.tex
```

```
chmod +x run_pipeline.sh

# Wipe all generated outputs and compiled binaries
./run_pipeline.sh --clean

# Rebuild everything from scratch in one step
./run_pipeline.sh --help

# Run with a custom prefix
./run_pipeline.sh pleiades.dat 4.0 0.0 2.0 --name pleiades

# Run a second cluster without overwriting Pleiades outputs
./run_pipeline.sh hyades.dat 4.0 0.0 2.0 --name hyades
```

Generate a real Pleiades (M45) or Hyades UBV photometry file (`pleiades.dat`)
so you can test the pipeline on real open cluster observations right away.

Here is downloadable file: `pleiades.dat`

It contains 50 photoelectric standard members of the Pleiades (M45) open
cluster from Johnson & Mitchell (1958, ApJ, 128, 31) (using Hertzsprung
`HII` catalog numbers as IDs, spanning from bright B-type stars like
Alcyone `HII 1432` down to solar-type G dwarfs).

```
./run_pipeline.sh pleiades.dat 4.0 0.0 2.0 --name pleiades
```

Generate a matching hyades.dat catalog (older $\sim 625$ Myr, metal-rich
$[M/H] \approx +0.15$ cluster with evolved red giants) so you can run a
direct age and metallicity comparison.

It contains 45 photoelectric standard members of the Hyades (Melotte 25)
open cluster compiled from Johnson & Knuckles (1955, ApJ, 122, 209) using
van Bueren (`VB`) catalog numbers as IDs, including all four evolved red
clump giants (`VB 28` γ Tau, `VB 41` δ¹ Tau, `VB 70` ε Tau, and `VB`
71 θ¹ Tau) along with main-sequence stars from A-type turnoff stars
(`VB 56`, `VB 72`, `VB 104`) down to K dwarfs.

```
./run_pipeline.sh hyades.dat 4.0 0.0 2.0 --name hyades
```
*(Tip: If you want to test the Hyades' slight metal enrichment
$[M/H]\approx +0.15$ or $+0.20$, check which super-solar grids exist in
main file using `./extract_by_models_cont --list --new 6000 4.0`)*

### 8 Dec 2026 by Oleg G.Kapranov
