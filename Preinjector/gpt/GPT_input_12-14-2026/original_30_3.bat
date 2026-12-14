gpt -o au_061526.gdf au4_sb2.in deltaB=0.027137 q11=4.630779 q12=4.496398 q21=5.962405 q22=12.594036 gun_voltage=320 rect_Bfield2=-0.026827 qlast=-0.7 Solfactor_2=0.257146 Efactor=0.9803817899 Bfactor=0.9792142427 

gdftrans -o traj_061526.gdf au_061526.gdf time x y z G
gdf2a -o traj_061526.txt traj_061526.gdf

gdfa -o pos_061526.gdf au_061526.gdf position stdG avgG nemixrms nemiyrms nemirrms avgspinx avgspiny avgspinz avgspinphi stdx stdy avgx avgy stdxy Dx Dxp Dy Dyp
gdf2a -o pos_061526.txt pos_061526.gdf



