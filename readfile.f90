program fluxread
  implicit none

  ! Variable declarations
  real, dimension(342)  :: wave, hnu, cont
  character(len = 80)   :: line
  real                  :: teff, grav, abund, f1, f2
  integer               :: i, model, num

  !
  ! Fluxes and Blocking Fractions (table 6)
  !
  do i = 1, 6
    read(5, '(a)') line
    print '(a)', line
  end do

  read(5, '(8f10.1)') wave
  print '(8f10.1)', wave

  do model = 1, 1200
    read(5, '(f7.0, f6.2, f6.2)') teff, grav, abund
    print 103, model, teff, grav, abund

    read(5, '(7e11.4)') hnu, cont
    print 104

    do i = 1, 342
      if (hnu(i) <= 0.0) cycle
      f1 = log10(1.19917e18*hnu(i) / wave(i)**2)
      f2 = 1.0-hnu(i) / cont(i)
      print 101, wave(i), f1, f2
    end do
  end do

  !
  ! MODELS (table 4)
  ! The parameters are Mass, T, P, Ne, kappa(Ross), RadiativeAcceleration
  !
  do model = 1, 1200
    read(5, '(a)') line
    print '(i5, a)', model, line

    num = 45
    if (model > 609) num = 69

    do i = 2, num
      read(5, '(a)') line
      print '(a)', line
    end do
  end do

  ! Format statements
  101 format(f9.1, f10.5, f6.3)
  103 format(' Model', i5, ': Teff=', f7.0, ' grav=', f6.2, ' Abun=', f6.2)
  104 format('   lambda   logFlux    BF')

end program fluxread
