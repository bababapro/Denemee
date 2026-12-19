-- Deobfuscated & Structured Luau: Throw An Egg Into Space
-- Blocks: 552, Closures: 62 (62 structured, 0 cyclic), Main: cyclic, Inlined: 59, StringsInlined: 0

local _U = {}
local _F = {}

function _F.fn_16(arg1)
    local A, D, F, G, JG, KG, L, N, OG, P, R, V, W
    R = 1
    G = {}
    N = arg1
    F = G
    D = 256
    V = 1
    KG = V<0
    L = R-V
    while true do
        L = L+V
        R = L<=D
        R = not KG and R
        R = (KG and (L>=D)) or R
        if not (R) then break end
        R = 1
        A = L
        G = A-R
        F[A] = G
    end
    L = N
    R = 256
    V = 2
    KG = -1
    A = KG<0
    D = R-KG
    while true do
        D = D+KG
        R = D<=V
        R = not A and R
        R = (A and (D>=V)) or R
        if not (R) then break end
        R = nil
        do local _ = {}end
        do local _ = {}end
        _G = {_U.u_GG(L)}
        W = D
        do local _ = {}end
        R = _G[1]
        do local _ = {}end
        JG = {_U.u_GG(R)}
        _G = JG[1]
        L = _G
        do local _ = {}end
        JG = ((_G[2]*256)+JG[2])%W
        do local _ = {}end
        JG = (JG+1)
        G = F[JG]
        OG = F[W]
        F[W] = G
        F[JG] = OG
    end
    A = 256
    D = {}
    W = 1
    P = W<0
    KG = 1-W
    while true do
        KG = KG+W
        if not ((P and (KG>=A)) or (not P and (KG<=A))) then break end
        V = KG
        G = F[V]+1
        D[G] = (V-1)
    end
    return F,D,L
end

function _F.fn_32(arg1, arg2, arg3, arg4)
    local A, D, F, FG, G, GG, JG, L, LG, NG, OG, P, QG, R, RG, SG, V, W, XG, YG
    D = arg4
    F = arg2
    _U.fn_32_cell_N = arg1
    L = arg3
    V = not _U.fn_32_cell_N
    R = V
    if not (V) then
        R = (F>5)
    end
    if R then
        return
    else
        R = "pcall"
        A = {E[R](function()
            local R
            return _U.fn_32_cell_N:GetChildren()
        end)}
        R = A[1]
        V = A[2]
        A = not R
        R = A
        if not (A) then
            R = not V
        end
        if R then
            return
        else
            R = "ipairs"
            G = E[R]
            P = {G(V)}
            R = P[1]
            W = P[3]
            A = P[2]
            P = R
            while true do
                W,GG = P(A,W)
                if not (W) then break end
                GG = G
                G = S[GG]
                if G then
                    _G = S[GG]
                    _G = _G[_U.helper_18(_U.helper_10(4391))]
                    G = not D[S[GG]]
                    if G then
                        G = S[GG]
                        D[G] = true
                        JG = type(_G)==_U.helper_18(_U.helper_10(4627))
                        XG = JG
                        if JG then
                            XG = tonumber(_G)
                        end
                        if XG then
                            XG = tonumber(_G)
                            L[XG] = true
                        end
                        SG = {pcall(function()
                            local D, F, N, R
                            F = _U.fn_32_GG:GetAttribute(_U.helper_18(_U.helper_10(4966)))
                            R = F
                            if not (F) then
                                F = G
                                D = _U.fn_32_GG:GetAttribute(_U.helper_18(_U.helper_10(4317)))
                                N = D
                                if not (D) then
                                    N = _U.fn_32_GG:GetAttribute(_U.helper_18(_U.helper_10(4451)))
                                end
                                R = N
                            end
                            return R
                        end)}
                        XG = SG[1]
                        JG = SG[2]
                        OG = XG
                        if XG then
                            OG = (type(JG)==_U.helper_18(_U.helper_10(4570)))
                        end
                        if OG then
                            L[JG] = true
                        end
                        SG = F<5
                        OG = SG
                        if SG then
                            QG = S[GG]:IsA(_U.helper_18(_U.helper_10(4881)))
                            SG = QG
                            RG = G
                            if not (QG) then
                                QG = G
                                LG = S[GG]:IsA(_U.helper_18(_U.helper_10(4568)))
                                NG = LG
                                if not (LG) then
                                    LG = G
                                    YG = S[GG]:IsA(_U.helper_18(_U.helper_10(4938)))
                                    FG = YG
                                    if not (YG) then
                                        FG = S[GG]:IsA(_U.helper_18(_U.helper_10(4419)))
                                    end
                                    NG = FG
                                end
                                SG = NG
                            end
                            OG = SG
                            G = RG
                        end
                        if OG then
                            G = _U.u_TG
                            G(S[GG],(F+1),L,D)
                        end
                    end
                    _G = {}
                end
            end
            return
        end
    end
end

function _F.fn_21()
    local BG = {}
    local A, CG, D, DG, EG, F, FG, G, GG, HG, IG, JG, KG, L, LG, N, OG, P, QG, R, RG, SG, TG, UG, V, VG, W, XG
    R = E.game
    N = R:GetService(_U.helper_18(_U.helper_10(4563)))
    R = _U.helper_18
    G = N[R(_U.helper_10(4424))]
    N = G
    F = typeof(N)~=_U.helper_18(_U.helper_10(4754))
    R = F
    if not (F) then
        R = (N[_U.helper_18(_U.helper_10(4571))]~=_U.helper_18(_U.helper_10(4284)))
    end
    if R then
        return G
    else
        F = type(N[_U.helper_18(_U.helper_10(4461))])~=_U.helper_18(_U.helper_10(4740))
        R = F
        if not (F) then
            R = (N[_U.helper_18(_U.helper_10(4534))]<=0)
        end
        if R then
            return G
        else
            F = type(N[_U.helper_18(_U.helper_10(4603))])~=_U.helper_18(_U.helper_10(4752))
            R = F
            if not (F) then
                R = (N[_U.helper_18(_U.helper_10(4390))]<0)
            end
            if R then
                return G
            else
                R = _U.helper_18
                F = N[R(_U.helper_10(4696))]
                R = E.typeof
                L = R(F)
                R = _U.helper_18
                G = L~=R(_U.helper_10(4394))
                if G then
                    return G
                else
                    R = F[_U.helper_18(_U.helper_10(4794))]
                    G = R~=Enum[_U.helper_18(_U.helper_10(4621))]
                    if G then
                        return G
                    else
                        R = E.type
                        L = R(F[_U.helper_18(_U.helper_10(4818))])
                        R = _U.helper_18
                        G = L~=R(_U.helper_10(4377))
                        if G then
                            do local _ = {}end
                            return G
                        else
                            L = F[_U.helper_18(_U.helper_10(4757))]<0
                            R = L
                            if not (L) then
                                R = (F[_U.helper_18(_U.helper_10(4550))]>4)
                            end
                            if R then
                                return G
                            else
                                L = type(F[_U.helper_18(_U.helper_10(4868))])~=_U.helper_18(_U.helper_10(4513))
                                R = L
                                if not (L) then
                                    R = (#F[_U.helper_18(_U.helper_10(4616))]<1)
                                end
                                if R then
                                    return G
                                else
                                    do local _ = {}end
                                    do local _ = {}end
                                    do local _ = {}end
                                    do local _ = {}end
                                    do local _ = {}end
                                    L = F==Enum[_U.helper_18(_U.helper_10(4838))][_U.helper_18(_U.helper_10(4725))]
                                    R = L
                                    do local _ = {}end
                                    if not (L) then
                                        R = (F==Enum[_U.helper_18(_U.helper_10(4536))][_U.helper_18(_U.helper_10(4537))])
                                    end
                                    G = not R
                                    if G then
                                        return G
                                    else
                                        D = F[_U.helper_18(_U.helper_10(4289))]~=0
                                        R = D
                                        if D then
                                            R = (F[_U.helper_18(_U.helper_10(4655))]~=4)
                                        end
                                        if R then
                                            return G
                                        else
                                            D = F[_U.helper_18(_U.helper_10(4877))]~=_U.helper_18(_U.helper_10(4569))
                                            R = D
                                            if D then
                                                R = (F[_U.helper_18(_U.helper_10(4948))]~=_U.helper_18(_U.helper_10(4879)))
                                            end
                                            if R then
                                                return G
                                            else
                                                R = "game"
                                                G = E[R]
                                                R = "GetService"
                                                R = G[R]
                                                R = R(G,_U.helper_18(_U.helper_10(4618)))
                                                D = R
                                                R = E.typeof
                                                V = R(D)
                                                R = _U.helper_18
                                                G = V~=R(_U.helper_10(4548))
                                                if G then
                                                    return G
                                                else
                                                    _G = {_U.helper_10(4630)}
                                                    V = type(D[_U.helper_18(table.unpack(_G))])~=_U.helper_18(_U.helper_10(4278))
                                                    R = V
                                                    if not (V) then
                                                        do local _ = {}end
                                                        _G = 4547
                                                        do local _ = {}end
                                                        do local _ = {}end
                                                        do local _ = {}end
                                                        do local _ = {}end
                                                        R = (#D[_U.helper_18(_U.helper_10(_G))]<2)
                                                    end
                                                    if R then
                                                        return G
                                                    else
                                                        _G = {_U.helper_10(4381)}
                                                        V = type(D[_U.helper_18(table.unpack(_G))])~=_U.helper_18(_U.helper_10(4573))
                                                        R = V
                                                        if not (V) then
                                                            _G = 4609
                                                            R = (#D[_U.helper_18(_U.helper_10(_G))]<2)
                                                        end
                                                        if R then
                                                            return G
                                                        else
                                                            R = "game"
                                                            G = E[R]
                                                            R = "GetService"
                                                            R = G[R]
                                                            R = R(G,_U.helper_18(_U.helper_10(4510)))
                                                            V = R
                                                            R = E.typeof
                                                            KG = R(V)
                                                            R = _U.helper_18
                                                            G = KG~=R(_U.helper_10(4842))
                                                            if G then
                                                                return G
                                                            else
                                                                _G = 4883
                                                                R = E.typeof
                                                                KG = R(V[_U.helper_18(_U.helper_10(_G))])
                                                                R = _U.helper_18
                                                                G = KG~=R(_U.helper_10(4350))
                                                                if G then
                                                                    return G
                                                                else
                                                                    _G = 4593
                                                                    R = E.typeof
                                                                    do local _ = {}end
                                                                    do local _ = {}end
                                                                    KG = R(V[_U.helper_18(_U.helper_10(_G))])
                                                                    do local _ = {}end
                                                                    R = _U.helper_18
                                                                    do local _ = {}end
                                                                    do local _ = {}end
                                                                    G = KG~=R(_U.helper_10(4634))
                                                                    if G then
                                                                        return G
                                                                    else
                                                                        R = "game"
                                                                        G = E[R]
                                                                        R = "GetService"
                                                                        R = G[R]
                                                                        R = R(G,_U.helper_18(_U.helper_10(4356)))
                                                                        KG = R
                                                                        R = E.typeof
                                                                        A = R(KG)
                                                                        R = _U.helper_18
                                                                        G = A~=R(_U.helper_10(4359))
                                                                        if G then
                                                                            return G
                                                                        else
                                                                            R = E.Vector2
                                                                            R = R[_U.helper_18(_U.helper_10(4751))](10000,10000)
                                                                            A = R
                                                                            R = _U.helper_18
                                                                            _G = "Enum"
                                                                            W = R(_U.helper_10(4635))
                                                                            _G = _U.helper_18
                                                                            R = 12
                                                                            EG = E[_G][_G(_U.helper_10(4297))]
                                                                            _G = _U.helper_18(_U.helper_10(4711))
                                                                            W = KG:GetTextSize(W,R,EG[_G],A)
                                                                            R = _U.helper_18
                                                                            _G = 4951
                                                                            P = R(_U.helper_10(_G))
                                                                            _G = E.Enum
                                                                            R = 12
                                                                            _G = _U.helper_18
                                                                            G = KG:GetTextSize(P,R,_G[_U.helper_18(_U.helper_10(4530))][_G(_U.helper_10(4898))],A)
                                                                            R = _U.helper_18
                                                                            P = G
                                                                            _G = {_U.helper_10(4846)}
                                                                            EG = R(table.unpack(_G))
                                                                            R = 48
                                                                            _G = Enum[_U.helper_18(_U.helper_10(4678))]
                                                                            G = KG:GetTextSize(EG,R,_G[_U.helper_18(_U.helper_10(4557))],A)
                                                                            EG = G
                                                                            _G = E.typeof
                                                                            _G = _U.helper_18
                                                                            GG = _G(W)~=_G(_U.helper_10(4620))
                                                                            R = GG
                                                                            if not (GG) then
                                                                                _G = G
                                                                                XG = typeof(P)~=_U.helper_18(_U.helper_10(4387))
                                                                                GG = XG
                                                                                if not (XG) then
                                                                                    do local _ = {}end
                                                                                    do local _ = {}end
                                                                                    do local _ = {}end
                                                                                    do local _ = {}end
                                                                                    GG = (typeof(EG)~=_U.helper_18(_U.helper_10(4869)))
                                                                                end
                                                                                G = _G
                                                                                R = GG
                                                                            end
                                                                            if R then
                                                                                return G
                                                                            else
                                                                                GG = G
                                                                                _G = P[_U.helper_18(_U.helper_10(4470))]>W[_U.helper_18(_U.helper_10(4918))]
                                                                                R = _G
                                                                                if _G then
                                                                                    _G = EG[_U.helper_18(_U.helper_10(4889))]>P[_U.helper_18(_U.helper_10(4645))]
                                                                                    R = _G
                                                                                end
                                                                                G = not R
                                                                                if G then
                                                                                    return G
                                                                                else
                                                                                    R = "game"
                                                                                    G = E[R]
                                                                                    R = "GetService"
                                                                                    R = G[R]
                                                                                    _G = {_U.helper_18(_U.helper_10(4455))}
                                                                                    R = R(G,table.unpack(_G))
                                                                                    GG = R
                                                                                    R = _U.helper_18
                                                                                    _G = R(_U.helper_10(4786))
                                                                                    R = math[_U.helper_18(_U.helper_10(4339))]
                                                                                    R(10000,99999)
                                                                                    _G = (_G..XG)
                                                                                    R = E.Instance
                                                                                    R = R[_U.helper_18(_U.helper_10(4769))](_U.helper_18(_U.helper_10(4379)))
                                                                                    XG = R
                                                                                    R = _U.helper_18(_U.helper_10(4647))
                                                                                    XG[R] = workspace
                                                                                    GG:AddTag(XG,_G)
                                                                                    G = GG:GetTagged(_G)
                                                                                    JG = G
                                                                                    OG = type(JG)~=_U.helper_18(_U.helper_10(4793))
                                                                                    R = OG
                                                                                    if not (OG) then
                                                                                        SG = G
                                                                                        RG = #JG~=1
                                                                                        OG = RG
                                                                                        if not (RG) then
                                                                                            OG = (JG[1]~=XG)
                                                                                        end
                                                                                        R = OG
                                                                                    end
                                                                                    if R then
                                                                                        return XG:Destroy()
                                                                                    else
                                                                                        R = "HasTag"
                                                                                        R = GG[R]
                                                                                        R = R(GG,XG,_G)
                                                                                        if not R then
                                                                                            return XG:Destroy()
                                                                                        else
                                                                                            GG:RemoveTag(XG,_G)
                                                                                            R = #GG:GetTagged(_G)
                                                                                            if R~=0 then
                                                                                                return XG:Destroy()
                                                                                            else
                                                                                                if GG:HasTag(XG,_G) then
                                                                                                    return XG:Destroy()
                                                                                                else
                                                                                                    R = "workspace"
                                                                                                    OG = E[R]
                                                                                                    SG = typeof(OG)~=_U.helper_18(_U.helper_10(4755))
                                                                                                    R = SG
                                                                                                    if not (SG) then
                                                                                                        R = (OG[_U.helper_18(_U.helper_10(4950))]~=_U.helper_18(_U.helper_10(4338)))
                                                                                                    end
                                                                                                    if R then
                                                                                                        return XG:Destroy()
                                                                                                    else
                                                                                                        SG = type(OG[_U.helper_18(_U.helper_10(4895))])~=_U.helper_18(_U.helper_10(4958))
                                                                                                        R = SG
                                                                                                        if not (SG) then
                                                                                                            R = (OG[_U.helper_18(_U.helper_10(4334))]<=0)
                                                                                                        end
                                                                                                        if R then
                                                                                                            do local _ = {}end
                                                                                                            do local _ = {}end
                                                                                                            do local _ = {}end
                                                                                                            return XG:Destroy()
                                                                                                        else
                                                                                                            R = "game"
                                                                                                            G = E[R]
                                                                                                            R = "GetService"
                                                                                                            R = G[R]
                                                                                                            R = R(G,_U.helper_18(_U.helper_10(4932)))
                                                                                                            SG = R
                                                                                                            R = E.typeof
                                                                                                            RG = R(SG)
                                                                                                            R = _U.helper_18
                                                                                                            if RG~=R(_U.helper_10(4665)) then
                                                                                                                return XG:Destroy()
                                                                                                            else
                                                                                                                R = E.type
                                                                                                                RG = R(SG[_U.helper_18(_U.helper_10(4291))])
                                                                                                                R = _U.helper_18
                                                                                                                if RG~=R(_U.helper_10(4970)) then
                                                                                                                    return XG:Destroy()
                                                                                                                else
                                                                                                                    R = "IsClient"
                                                                                                                    R = SG[R]
                                                                                                                    R = R(SG)
                                                                                                                    if R~=true then
                                                                                                                        do local _ = {}end
                                                                                                                        return XG:Destroy()
                                                                                                                    else
                                                                                                                        R = E.Vector3
                                                                                                                        R = R[_U.helper_18(_U.helper_10(4277))](2,3,4)
                                                                                                                        RG = R
                                                                                                                        R = E.Vector3
                                                                                                                        R = R[_U.helper_18(_U.helper_10(4718))](5,6,7)
                                                                                                                        QG = RG:Cross(R)
                                                                                                                        R = E.typeof
                                                                                                                        FG = R(QG)
                                                                                                                        R = _U.helper_18
                                                                                                                        G = FG~=R(_U.helper_10(4448))
                                                                                                                        if G then
                                                                                                                            return XG:Destroy()
                                                                                                                        else
                                                                                                                            FG = QG[_U.helper_18(_U.helper_10(4460))]~=-3
                                                                                                                            R = FG
                                                                                                                            if not (FG) then
                                                                                                                                LG = G
                                                                                                                                DG = QG[_U.helper_18(_U.helper_10(4409))]~=6
                                                                                                                                FG = DG
                                                                                                                                if not (DG) then
                                                                                                                                    FG = (QG[_U.helper_18(_U.helper_10(4540))]~=-3)
                                                                                                                                end
                                                                                                                                R = FG
                                                                                                                            end
                                                                                                                            if R then
                                                                                                                                return XG:Destroy()
                                                                                                                            else
                                                                                                                                R = E.CFrame
                                                                                                                                R = R[_U.helper_18(_U.helper_10(4631))](10,20,30)
                                                                                                                                G = R:Inverse()
                                                                                                                                R = E.typeof
                                                                                                                                LG = G
                                                                                                                                DG = R(LG)
                                                                                                                                R = _U.helper_18
                                                                                                                                if DG~=R(_U.helper_10(4449)) then
                                                                                                                                    return XG:Destroy()
                                                                                                                                else
                                                                                                                                    R = math[_U.helper_18(_U.helper_10(4788))]
                                                                                                                                    DG = R((LG[_U.helper_18(_U.helper_10(4489))][_U.helper_18(_U.helper_10(4522))]+10))
                                                                                                                                    R = 0.01
                                                                                                                                    if DG>R then
                                                                                                                                        return XG:Destroy()
                                                                                                                                    else
                                                                                                                                        R = math[_U.helper_18(_U.helper_10(4613))]
                                                                                                                                        DG = R((LG[_U.helper_18(_U.helper_10(4351))][_U.helper_18(_U.helper_10(4682))]+20))
                                                                                                                                        R = 0.01
                                                                                                                                        if DG>R then
                                                                                                                                            return XG:Destroy()
                                                                                                                                        else
                                                                                                                                            R = math[_U.helper_18(_U.helper_10(4912))]
                                                                                                                                            DG = R((LG[_U.helper_18(_U.helper_10(4900))][_U.helper_18(_U.helper_10(4834))]+30))
                                                                                                                                            R = 0.01
                                                                                                                                            if DG>R then
                                                                                                                                                return XG:Destroy()
                                                                                                                                            else
                                                                                                                                                R = E.UDim2
                                                                                                                                                R = R[_U.helper_18(_U.helper_10(4507))](0.5,10,0.2,20)
                                                                                                                                                DG = R
                                                                                                                                                R = E.UDim2
                                                                                                                                                R = R[_U.helper_18(_U.helper_10(4335))](0.1,5,0.1,5)
                                                                                                                                                CG = (DG+R)
                                                                                                                                                R = E.typeof
                                                                                                                                                VG = R(CG)
                                                                                                                                                R = _U.helper_18
                                                                                                                                                if VG~=R(_U.helper_10(4444)) then
                                                                                                                                                    return XG:Destroy()
                                                                                                                                                else
                                                                                                                                                    R = math[_U.helper_18(_U.helper_10(4949))]
                                                                                                                                                    VG = R((CG[_U.helper_18(_U.helper_10(4939))][_U.helper_18(_U.helper_10(4374))]-0.6))
                                                                                                                                                    R = 0.001
                                                                                                                                                    if VG>R then
                                                                                                                                                        return XG:Destroy()
                                                                                                                                                    else
                                                                                                                                                        VG = CG[_U.helper_18(_U.helper_10(4876))][_U.helper_18(_U.helper_10(4368))]~=15
                                                                                                                                                        R = VG
                                                                                                                                                        if not (VG) then
                                                                                                                                                            do local _ = {}end
                                                                                                                                                            do local _ = {}end
                                                                                                                                                            do local _ = {}end
                                                                                                                                                            R = (CG[_U.helper_18(_U.helper_10(4454))][_U.helper_18(_U.helper_10(4396))]~=25)
                                                                                                                                                        end
                                                                                                                                                        if R then
                                                                                                                                                            return XG:Destroy()
                                                                                                                                                        else
                                                                                                                                                            R = _U.helper_18(_U.helper_10(4608))
                                                                                                                                                            XG[R] = BrickColor[_U.helper_18(_U.helper_10(4296))](_U.helper_18(_U.helper_10(4962)))
                                                                                                                                                            R = E.typeof
                                                                                                                                                            VG = R(XG[_U.helper_18(_U.helper_10(4431))])
                                                                                                                                                            R = _U.helper_18
                                                                                                                                                            G = VG~=R(_U.helper_10(4531))
                                                                                                                                                            if G then
                                                                                                                                                                do local _ = {}end
                                                                                                                                                                return XG:Destroy()
                                                                                                                                                            else
                                                                                                                                                                VG = XG[_U.helper_18(_U.helper_10(4792))][_U.helper_18(_U.helper_10(4657))]<0.99
                                                                                                                                                                R = VG
                                                                                                                                                                if not (VG) then
                                                                                                                                                                    HG = G
                                                                                                                                                                    TG = XG[_U.helper_18(_U.helper_10(4671))][_U.helper_18(_U.helper_10(4436))]>0.01
                                                                                                                                                                    VG = TG
                                                                                                                                                                    if not (TG) then
                                                                                                                                                                        VG = (XG[_U.helper_18(_U.helper_10(4304))][_U.helper_18(_U.helper_10(4646))]>0.01)
                                                                                                                                                                    end
                                                                                                                                                                    R = VG
                                                                                                                                                                end
                                                                                                                                                                if R then
                                                                                                                                                                    return XG:Destroy()
                                                                                                                                                                else
                                                                                                                                                                    R = _U.helper_18(_U.helper_10(4322))
                                                                                                                                                                    XG[R] = Vector3[_U.helper_18(_U.helper_10(4553))](4,4,4)
                                                                                                                                                                    R = XG[_U.helper_18(_U.helper_10(4614))][_U.helper_18(_U.helper_10(4315))]
                                                                                                                                                                    if R~=4 then
                                                                                                                                                                        return XG:Destroy()
                                                                                                                                                                    else
                                                                                                                                                                        R = "IsDescendantOf"
                                                                                                                                                                        R = XG[R]
                                                                                                                                                                        R = R(XG,OG)
                                                                                                                                                                        if not R then
                                                                                                                                                                            return XG:Destroy()
                                                                                                                                                                        else
                                                                                                                                                                            XG:Destroy()
                                                                                                                                                                            R = XG[_U.helper_18(_U.helper_10(4724))]
                                                                                                                                                                            G = R~=nil
                                                                                                                                                                            if G then
                                                                                                                                                                                return G
                                                                                                                                                                            else
                                                                                                                                                                                R = E.typeof
                                                                                                                                                                                VG = R(Instance[_U.helper_18(_U.helper_10(4658))](_U.helper_18(_U.helper_10(4819)))[_U.helper_18(_U.helper_10(4383))])
                                                                                                                                                                                R = _U.helper_18
                                                                                                                                                                                G = VG~=R(_U.helper_10(4764))
                                                                                                                                                                                if G then
                                                                                                                                                                                    return G
                                                                                                                                                                                else
                                                                                                                                                                                    R = "game"
                                                                                                                                                                                    G = E[R]
                                                                                                                                                                                    R = "GetService"
                                                                                                                                                                                    R = G[R]
                                                                                                                                                                                    R = R(G,_U.helper_18(_U.helper_10(4432)))
                                                                                                                                                                                    VG = R
                                                                                                                                                                                    R = E.typeof
                                                                                                                                                                                    HG = R(VG:GetMouseLocation())
                                                                                                                                                                                    R = _U.helper_18
                                                                                                                                                                                    G = HG~=R(_U.helper_10(4282))
                                                                                                                                                                                    if G then
                                                                                                                                                                                        return G
                                                                                                                                                                                    else
                                                                                                                                                                                        R = E.typeof
                                                                                                                                                                                        HG = R(VG:GetPlatform())
                                                                                                                                                                                        R = _U.helper_18
                                                                                                                                                                                        G = HG~=R(_U.helper_10(4702))
                                                                                                                                                                                        if G then
                                                                                                                                                                                            return G
                                                                                                                                                                                        else
                                                                                                                                                                                            R = VG:GetPlatform()[_U.helper_18(_U.helper_10(4604))]
                                                                                                                                                                                            G = R==_U.helper_18(_U.helper_10(4906))
                                                                                                                                                                                            if G then
                                                                                                                                                                                                return G
                                                                                                                                                                                            else
                                                                                                                                                                                                R = E.typeof
                                                                                                                                                                                                TG = R(N:WaitForChild(_U.helper_18(_U.helper_10(4805))))
                                                                                                                                                                                                R = _U.helper_18
                                                                                                                                                                                                G = TG~=R(_U.helper_10(4532))
                                                                                                                                                                                                if G then
                                                                                                                                                                                                    return G
                                                                                                                                                                                                else
                                                                                                                                                                                                    R = "game"
                                                                                                                                                                                                    G = E[R]
                                                                                                                                                                                                    R = "GetService"
                                                                                                                                                                                                    R = G[R]
                                                                                                                                                                                                    R = R(G,_U.helper_18(_U.helper_10(4742)))
                                                                                                                                                                                                    TG = R
                                                                                                                                                                                                    R = _U.helper_18
                                                                                                                                                                                                    IG = TG[R(_U.helper_10(4310))]
                                                                                                                                                                                                    R = 0
                                                                                                                                                                                                    G = IG<=R
                                                                                                                                                                                                    if G then
                                                                                                                                                                                                        return G
                                                                                                                                                                                                    else
                                                                                                                                                                                                        R = math[_U.helper_18(_U.helper_10(4437))]
                                                                                                                                                                                                        UG = (IG*R)
                                                                                                                                                                                                        R = math[_U.helper_18(_U.helper_10(4527))]
                                                                                                                                                                                                        BG[1] = R(((UG/math[_U.helper_18(_U.helper_10(4465))])-IG))
                                                                                                                                                                                                        R = 1e-05
                                                                                                                                                                                                        G = BG[1]>R
                                                                                                                                                                                                        if G then
                                                                                                                                                                                                            return G
                                                                                                                                                                                                        else
                                                                                                                                                                                                            R = E.Instance
                                                                                                                                                                                                            R = R[_U.helper_18(_U.helper_10(4651))](_U.helper_18(_U.helper_10(4662)))
                                                                                                                                                                                                            BG[1] = R
                                                                                                                                                                                                            R = _U.helper_18(_U.helper_10(4850))
                                                                                                                                                                                                            BG[1][R] = Enum[_U.helper_18(_U.helper_10(4345))][_U.helper_18(_U.helper_10(4837))]
                                                                                                                                                                                                            R = BG[1][_U.helper_18(_U.helper_10(4666))]
                                                                                                                                                                                                            if R~=Enum[_U.helper_18(_U.helper_10(4301))][_U.helper_18(_U.helper_10(4585))] then
                                                                                                                                                                                                                return BG[1]:Destroy()
                                                                                                                                                                                                            else
                                                                                                                                                                                                                R = _U.helper_18(_U.helper_10(4643))
                                                                                                                                                                                                                BG[1][R] = Enum[_U.helper_18(_U.helper_10(4683))][_U.helper_18(_U.helper_10(4407))]
                                                                                                                                                                                                                R = BG[1][_U.helper_18(_U.helper_10(4691))]
                                                                                                                                                                                                                if R~=Enum[_U.helper_18(_U.helper_10(4590))][_U.helper_18(_U.helper_10(4600))] then
                                                                                                                                                                                                                    return BG[1]:Destroy()
                                                                                                                                                                                                                else
                                                                                                                                                                                                                    BG[1]:Destroy()
                                                                                                                                                                                                                    R = E.Instance
                                                                                                                                                                                                                    R = R[_U.helper_18(_U.helper_10(4466))](_U.helper_18(_U.helper_10(4863)))
                                                                                                                                                                                                                    G = _U.helper_18
                                                                                                                                                                                                                    BG[4] = {_U.helper_10(4378)}
                                                                                                                                                                                                                    BG[2] = R
                                                                                                                                                                                                                    R = G(table.unpack(BG[4]))
                                                                                                                                                                                                                    BG[2][R] = (UDim2[_U.helper_18(_U.helper_10(4300))](0.5,0,1,-50))
                                                                                                                                                                                                                    BG[3] = BG[2][_U.helper_18(_U.helper_10(4393))][_U.helper_18(_U.helper_10(4784))][_U.helper_18(_U.helper_10(4699))]~=0.5
                                                                                                                                                                                                                    R = BG[3]
                                                                                                                                                                                                                    if not (BG[3]) then
                                                                                                                                                                                                                        R = (BG[2][_U.helper_18(_U.helper_10(4385))][_U.helper_18(_U.helper_10(4930))][_U.helper_18(_U.helper_10(4973))]~=-50)
                                                                                                                                                                                                                    end
                                                                                                                                                                                                                    if R then
                                                                                                                                                                                                                        return BG[2]:Destroy()
                                                                                                                                                                                                                    else
                                                                                                                                                                                                                        BG[2]:Destroy()
                                                                                                                                                                                                                        R = E.Instance
                                                                                                                                                                                                                        R = R[_U.helper_18(_U.helper_10(4727))](_U.helper_18(_U.helper_10(4700)))
                                                                                                                                                                                                                        BG[3] = R
                                                                                                                                                                                                                        R = _U.helper_18(_U.helper_10(4940))
                                                                                                                                                                                                                        Color3[_U.helper_18(_U.helper_10(4748))](_U.helper_18(_U.helper_10(4615)))
                                                                                                                                                                                                                        BG[4] = BG[3][_U.helper_18(_U.helper_10(4425))][_U.helper_18(_U.helper_10(4857))]<0.99
                                                                                                                                                                                                                        R = BG[4]
                                                                                                                                                                                                                        if not (BG[4]) then
                                                                                                                                                                                                                            R = (BG[3][_U.helper_18(_U.helper_10(4361))][_U.helper_18(_U.helper_10(4698))]<0.99)
                                                                                                                                                                                                                        end
                                                                                                                                                                                                                        if R then
                                                                                                                                                                                                                            return BG[3]:Destroy()
                                                                                                                                                                                                                        else
                                                                                                                                                                                                                            BG[3]:Destroy()
                                                                                                                                                                                                                            R = E.task
                                                                                                                                                                                                                            G = R[_U.helper_18(_U.helper_10(4747))]
                                                                                                                                                                                                                            R = G(0.1)
                                                                                                                                                                                                                            BG[4] = R
                                                                                                                                                                                                                            BG[5] = typeof(BG[4])~=_U.helper_18(_U.helper_10(4768))
                                                                                                                                                                                                                            R = BG[5]
                                                                                                                                                                                                                            if not (BG[5]) then
                                                                                                                                                                                                                                BG[6] = G
                                                                                                                                                                                                                                BG[7] = BG[4]<=0
                                                                                                                                                                                                                                BG[5] = BG[7]
                                                                                                                                                                                                                                if not (BG[7]) then
                                                                                                                                                                                                                                    BG[5] = (BG[4]>1)
                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                G = BG[6]
                                                                                                                                                                                                                                R = BG[5]
                                                                                                                                                                                                                            end
                                                                                                                                                                                                                            if R then
                                                                                                                                                                                                                                return G
                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                R = "GetMouse"
                                                                                                                                                                                                                                R = N[R]
                                                                                                                                                                                                                                R = R(N)
                                                                                                                                                                                                                                G = R==nil
                                                                                                                                                                                                                                if G then
                                                                                                                                                                                                                                    return G
                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                    R = E.workspace
                                                                                                                                                                                                                                    G = R[_U.helper_18(_U.helper_10(4575))]
                                                                                                                                                                                                                                    BG[5] = G
                                                                                                                                                                                                                                    BG[6] = not BG[5]
                                                                                                                                                                                                                                    R = BG[6]
                                                                                                                                                                                                                                    if not (BG[6]) then
                                                                                                                                                                                                                                        R = (BG[5][_U.helper_18(_U.helper_10(4960))]<=0)
                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                    if R then
                                                                                                                                                                                                                                        return G
                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                        R = E.workspace
                                                                                                                                                                                                                                        R = R[_U.helper_18(_U.helper_10(4508))][_U.helper_18(_U.helper_10(4829))]
                                                                                                                                                                                                                                        G = R==Color3[_U.helper_18(_U.helper_10(4475))](0,0,0)
                                                                                                                                                                                                                                        if G then
                                                                                                                                                                                                                                            return G
                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                            R = _U.helper_18
                                                                                                                                                                                                                                            do local _ = {}end
                                                                                                                                                                                                                                            do local _ = {}end
                                                                                                                                                                                                                                            BG[7] = N[R(_U.helper_10(4380))]
                                                                                                                                                                                                                                            R = BG[7]
                                                                                                                                                                                                                                            if BG[7] then
                                                                                                                                                                                                                                                R = BG[7]:FindFirstChild(_U.helper_18(_U.helper_10(4364)))
                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                            if R then
                                                                                                                                                                                                                                                R = _U.helper_18
                                                                                                                                                                                                                                                G = BG[7]:FindFirstChild(R(_U.helper_10(4816)))
                                                                                                                                                                                                                                                BG[8] = G
                                                                                                                                                                                                                                                BG[9] = BG[8][_U.helper_18(_U.helper_10(4504))]<0
                                                                                                                                                                                                                                                R = BG[9]
                                                                                                                                                                                                                                                if not (BG[9]) then
                                                                                                                                                                                                                                                    R = (BG[8][_U.helper_18(_U.helper_10(4541))]<=0)
                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                if R then
                                                                                                                                                                                                                                                    return G
                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                    R = "game"
                                                                                                                                                                                                                                                    G = E[R]
                                                                                                                                                                                                                                                    R = "GetService"
                                                                                                                                                                                                                                                    do local _ = {}end
                                                                                                                                                                                                                                                    R = G[R]
                                                                                                                                                                                                                                                    do local _ = {}end
                                                                                                                                                                                                                                                    R = R(G,_U.helper_18(_U.helper_10(4750)))
                                                                                                                                                                                                                                                    BG[8] = R
                                                                                                                                                                                                                                                    R = E.type
                                                                                                                                                                                                                                                    do local _ = {}end
                                                                                                                                                                                                                                                    do local _ = {}end
                                                                                                                                                                                                                                                    do local _ = {}end
                                                                                                                                                                                                                                                    do local _ = {}end
                                                                                                                                                                                                                                                    BG[9] = R(BG[8][_U.helper_18(_U.helper_10(4916))])
                                                                                                                                                                                                                                                    R = _U.helper_18
                                                                                                                                                                                                                                                    do local _ = {}end
                                                                                                                                                                                                                                                    G = BG[9]~=R(_U.helper_10(4331))
                                                                                                                                                                                                                                                    if G then
                                                                                                                                                                                                                                                        return G
                                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                                        R = "game"
                                                                                                                                                                                                                                                        G = E[R]
                                                                                                                                                                                                                                                        R = "GetService"
                                                                                                                                                                                                                                                        R = G[R]
                                                                                                                                                                                                                                                        R = R(G,_U.helper_18(_U.helper_10(4679)))
                                                                                                                                                                                                                                                        BG[9] = R
                                                                                                                                                                                                                                                        R = E.type
                                                                                                                                                                                                                                                        BG[10] = R(BG[9][_U.helper_18(_U.helper_10(4968))])
                                                                                                                                                                                                                                                        R = _U.helper_18
                                                                                                                                                                                                                                                        G = BG[10]~=R(_U.helper_10(4327))
                                                                                                                                                                                                                                                        if G then
                                                                                                                                                                                                                                                            return G
                                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                                            R = Enum[_U.helper_18(_U.helper_10(4668))][_U.helper_18(_U.helper_10(4800))]
                                                                                                                                                                                                                                                            BG[10] = BG[9]:GetCoreGuiEnabled(R)
                                                                                                                                                                                                                                                            R = E.typeof
                                                                                                                                                                                                                                                            BG[11] = R(BG[10])
                                                                                                                                                                                                                                                            R = _U.helper_18
                                                                                                                                                                                                                                                            G = BG[11]~=R(_U.helper_10(4482))
                                                                                                                                                                                                                                                            if G then
                                                                                                                                                                                                                                                                return G
                                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                                R = "game"
                                                                                                                                                                                                                                                                G = E[R]
                                                                                                                                                                                                                                                                R = "GetService"
                                                                                                                                                                                                                                                                R = G[R]
                                                                                                                                                                                                                                                                R = R(G,_U.helper_18(_U.helper_10(4910)))
                                                                                                                                                                                                                                                                BG[11] = R
                                                                                                                                                                                                                                                                R = E.type
                                                                                                                                                                                                                                                                BG[12] = R(BG[11][_U.helper_18(_U.helper_10(4290))])
                                                                                                                                                                                                                                                                R = _U.helper_18
                                                                                                                                                                                                                                                                G = BG[12]~=R(_U.helper_10(4972))
                                                                                                                                                                                                                                                                if G then
                                                                                                                                                                                                                                                                    return G
                                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                                    R = E.Instance
                                                                                                                                                                                                                                                                    R = R[_U.helper_18(_U.helper_10(4402))](_U.helper_18(_U.helper_10(4597)))
                                                                                                                                                                                                                                                                    G = _U.helper_18
                                                                                                                                                                                                                                                                    BG[12] = R
                                                                                                                                                                                                                                                                    R = G(_U.helper_10(4726))
                                                                                                                                                                                                                                                                    BG[14] = _U.helper_18(_U.helper_10(4841))
                                                                                                                                                                                                                                                                    math[_U.helper_18(_U.helper_10(4670))](1000,9999)
                                                                                                                                                                                                                                                                    BG[12][R] = (BG[14]..BG[15])
                                                                                                                                                                                                                                                                    R = E.Instance
                                                                                                                                                                                                                                                                    R = R[_U.helper_18(_U.helper_10(4542))](_U.helper_18(_U.helper_10(4777)))
                                                                                                                                                                                                                                                                    G = _U.helper_18
                                                                                                                                                                                                                                                                    BG[13] = R
                                                                                                                                                                                                                                                                    R = G(_U.helper_10(4923))
                                                                                                                                                                                                                                                                    _U.helper_18(_U.helper_10(4852))
                                                                                                                                                                                                                                                                    R = _U.helper_18(_U.helper_10(4821))
                                                                                                                                                                                                                                                                    R = _U.helper_18(_U.helper_10(4739))
                                                                                                                                                                                                                                                                    R = E.Instance
                                                                                                                                                                                                                                                                    R = R[_U.helper_18(_U.helper_10(4706))](_U.helper_18(_U.helper_10(4320)))
                                                                                                                                                                                                                                                                    G = _U.helper_18
                                                                                                                                                                                                                                                                    BG[15] = _U.helper_10
                                                                                                                                                                                                                                                                    BG[14] = R
                                                                                                                                                                                                                                                                    R = G(BG[15](4370))
                                                                                                                                                                                                                                                                    _U.helper_18(_U.helper_10(4878))
                                                                                                                                                                                                                                                                    R = _U.helper_18(_U.helper_10(4365))
                                                                                                                                                                                                                                                                    R = _U.helper_18(_U.helper_10(4594))
                                                                                                                                                                                                                                                                    BG[15] = BG[12]:GetDescendants()
                                                                                                                                                                                                                                                                    BG[16] = typeof(BG[15])~=_U.helper_18(_U.helper_10(4561))
                                                                                                                                                                                                                                                                    R = BG[16]
                                                                                                                                                                                                                                                                    if not (BG[16]) then
                                                                                                                                                                                                                                                                        R = (#BG[15]~=2)
                                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                                    if R then
                                                                                                                                                                                                                                                                        return BG[12]:Destroy()
                                                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                                                        BG[16] = BG[12]:Clone()
                                                                                                                                                                                                                                                                        BG[17] = BG[16][_U.helper_18(_U.helper_10(4440))]~=nil
                                                                                                                                                                                                                                                                        R = BG[17]
                                                                                                                                                                                                                                                                        if not (BG[17]) then
                                                                                                                                                                                                                                                                            R = (#BG[16]:GetChildren()~=2)
                                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                                        if R then
                                                                                                                                                                                                                                                                            BG[12]:Destroy()
                                                                                                                                                                                                                                                                            return BG[16]:Destroy()
                                                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                                                            BG[12]:ClearAllChildren()
                                                                                                                                                                                                                                                                            R = #BG[12]:GetChildren()
                                                                                                                                                                                                                                                                            if R~=0 then
                                                                                                                                                                                                                                                                                BG[12]:Destroy()
                                                                                                                                                                                                                                                                                return BG[16]:Destroy()
                                                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                                                BG[12]:Destroy()
                                                                                                                                                                                                                                                                                R = "game"
                                                                                                                                                                                                                                                                                BG[16]:Destroy()
                                                                                                                                                                                                                                                                                G = E[R]
                                                                                                                                                                                                                                                                                R = "GetService"
                                                                                                                                                                                                                                                                                R = G[R]
                                                                                                                                                                                                                                                                                R = R(G,_U.helper_18(_U.helper_10(4294)))
                                                                                                                                                                                                                                                                                BG[17] = R
                                                                                                                                                                                                                                                                                R = "game"
                                                                                                                                                                                                                                                                                G = E[R]
                                                                                                                                                                                                                                                                                R = "GetService"
                                                                                                                                                                                                                                                                                R = G[R]
                                                                                                                                                                                                                                                                                R = R(G,_U.helper_18(_U.helper_10(4766)))
                                                                                                                                                                                                                                                                                G = BG[17]~=R
                                                                                                                                                                                                                                                                                if G then
                                                                                                                                                                                                                                                                                    return G
                                                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                                                    return true
                                                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                R = "game"
                                                                                                                                                                                                                                                G = E[R]
                                                                                                                                                                                                                                                R = "GetService"
                                                                                                                                                                                                                                                do local _ = {}end
                                                                                                                                                                                                                                                R = G[R]
                                                                                                                                                                                                                                                do local _ = {}end
                                                                                                                                                                                                                                                R = R(G,_U.helper_18(_U.helper_10(4750)))
                                                                                                                                                                                                                                                BG[8] = R
                                                                                                                                                                                                                                                R = E.type
                                                                                                                                                                                                                                                do local _ = {}end
                                                                                                                                                                                                                                                do local _ = {}end
                                                                                                                                                                                                                                                do local _ = {}end
                                                                                                                                                                                                                                                do local _ = {}end
                                                                                                                                                                                                                                                BG[9] = R(BG[8][_U.helper_18(_U.helper_10(4916))])
                                                                                                                                                                                                                                                R = _U.helper_18
                                                                                                                                                                                                                                                do local _ = {}end
                                                                                                                                                                                                                                                G = BG[9]~=R(_U.helper_10(4331))
                                                                                                                                                                                                                                                if G then
                                                                                                                                                                                                                                                    return G
                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                    R = "game"
                                                                                                                                                                                                                                                    G = E[R]
                                                                                                                                                                                                                                                    R = "GetService"
                                                                                                                                                                                                                                                    R = G[R]
                                                                                                                                                                                                                                                    R = R(G,_U.helper_18(_U.helper_10(4679)))
                                                                                                                                                                                                                                                    BG[9] = R
                                                                                                                                                                                                                                                    R = E.type
                                                                                                                                                                                                                                                    BG[10] = R(BG[9][_U.helper_18(_U.helper_10(4968))])
                                                                                                                                                                                                                                                    R = _U.helper_18
                                                                                                                                                                                                                                                    G = BG[10]~=R(_U.helper_10(4327))
                                                                                                                                                                                                                                                    if G then
                                                                                                                                                                                                                                                        return G
                                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                                        R = Enum[_U.helper_18(_U.helper_10(4668))][_U.helper_18(_U.helper_10(4800))]
                                                                                                                                                                                                                                                        BG[10] = BG[9]:GetCoreGuiEnabled(R)
                                                                                                                                                                                                                                                        R = E.typeof
                                                                                                                                                                                                                                                        BG[11] = R(BG[10])
                                                                                                                                                                                                                                                        R = _U.helper_18
                                                                                                                                                                                                                                                        G = BG[11]~=R(_U.helper_10(4482))
                                                                                                                                                                                                                                                        if G then
                                                                                                                                                                                                                                                            return G
                                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                                            R = "game"
                                                                                                                                                                                                                                                            G = E[R]
                                                                                                                                                                                                                                                            R = "GetService"
                                                                                                                                                                                                                                                            R = G[R]
                                                                                                                                                                                                                                                            R = R(G,_U.helper_18(_U.helper_10(4910)))
                                                                                                                                                                                                                                                            BG[11] = R
                                                                                                                                                                                                                                                            R = E.type
                                                                                                                                                                                                                                                            BG[12] = R(BG[11][_U.helper_18(_U.helper_10(4290))])
                                                                                                                                                                                                                                                            R = _U.helper_18
                                                                                                                                                                                                                                                            G = BG[12]~=R(_U.helper_10(4972))
                                                                                                                                                                                                                                                            if G then
                                                                                                                                                                                                                                                                return G
                                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                                R = E.Instance
                                                                                                                                                                                                                                                                R = R[_U.helper_18(_U.helper_10(4402))](_U.helper_18(_U.helper_10(4597)))
                                                                                                                                                                                                                                                                G = _U.helper_18
                                                                                                                                                                                                                                                                BG[12] = R
                                                                                                                                                                                                                                                                R = G(_U.helper_10(4726))
                                                                                                                                                                                                                                                                BG[14] = _U.helper_18(_U.helper_10(4841))
                                                                                                                                                                                                                                                                math[_U.helper_18(_U.helper_10(4670))](1000,9999)
                                                                                                                                                                                                                                                                BG[12][R] = (BG[14]..BG[15])
                                                                                                                                                                                                                                                                R = E.Instance
                                                                                                                                                                                                                                                                R = R[_U.helper_18(_U.helper_10(4542))](_U.helper_18(_U.helper_10(4777)))
                                                                                                                                                                                                                                                                G = _U.helper_18
                                                                                                                                                                                                                                                                BG[13] = R
                                                                                                                                                                                                                                                                R = G(_U.helper_10(4923))
                                                                                                                                                                                                                                                                _U.helper_18(_U.helper_10(4852))
                                                                                                                                                                                                                                                                R = _U.helper_18(_U.helper_10(4821))
                                                                                                                                                                                                                                                                R = _U.helper_18(_U.helper_10(4739))
                                                                                                                                                                                                                                                                R = E.Instance
                                                                                                                                                                                                                                                                R = R[_U.helper_18(_U.helper_10(4706))](_U.helper_18(_U.helper_10(4320)))
                                                                                                                                                                                                                                                                G = _U.helper_18
                                                                                                                                                                                                                                                                BG[15] = _U.helper_10
                                                                                                                                                                                                                                                                BG[14] = R
                                                                                                                                                                                                                                                                R = G(BG[15](4370))
                                                                                                                                                                                                                                                                _U.helper_18(_U.helper_10(4878))
                                                                                                                                                                                                                                                                R = _U.helper_18(_U.helper_10(4365))
                                                                                                                                                                                                                                                                R = _U.helper_18(_U.helper_10(4594))
                                                                                                                                                                                                                                                                BG[15] = BG[12]:GetDescendants()
                                                                                                                                                                                                                                                                BG[16] = typeof(BG[15])~=_U.helper_18(_U.helper_10(4561))
                                                                                                                                                                                                                                                                R = BG[16]
                                                                                                                                                                                                                                                                if not (BG[16]) then
                                                                                                                                                                                                                                                                    R = (#BG[15]~=2)
                                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                                if R then
                                                                                                                                                                                                                                                                    return BG[12]:Destroy()
                                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                                    BG[16] = BG[12]:Clone()
                                                                                                                                                                                                                                                                    BG[17] = BG[16][_U.helper_18(_U.helper_10(4440))]~=nil
                                                                                                                                                                                                                                                                    R = BG[17]
                                                                                                                                                                                                                                                                    if not (BG[17]) then
                                                                                                                                                                                                                                                                        R = (#BG[16]:GetChildren()~=2)
                                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                                    if R then
                                                                                                                                                                                                                                                                        BG[12]:Destroy()
                                                                                                                                                                                                                                                                        return BG[16]:Destroy()
                                                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                                                        BG[12]:ClearAllChildren()
                                                                                                                                                                                                                                                                        R = #BG[12]:GetChildren()
                                                                                                                                                                                                                                                                        if R~=0 then
                                                                                                                                                                                                                                                                            BG[12]:Destroy()
                                                                                                                                                                                                                                                                            return BG[16]:Destroy()
                                                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                                                            BG[12]:Destroy()
                                                                                                                                                                                                                                                                            R = "game"
                                                                                                                                                                                                                                                                            BG[16]:Destroy()
                                                                                                                                                                                                                                                                            G = E[R]
                                                                                                                                                                                                                                                                            R = "GetService"
                                                                                                                                                                                                                                                                            R = G[R]
                                                                                                                                                                                                                                                                            R = R(G,_U.helper_18(_U.helper_10(4294)))
                                                                                                                                                                                                                                                                            BG[17] = R
                                                                                                                                                                                                                                                                            R = "game"
                                                                                                                                                                                                                                                                            G = E[R]
                                                                                                                                                                                                                                                                            R = "GetService"
                                                                                                                                                                                                                                                                            R = G[R]
                                                                                                                                                                                                                                                                            R = R(G,_U.helper_18(_U.helper_10(4766)))
                                                                                                                                                                                                                                                                            G = BG[17]~=R
                                                                                                                                                                                                                                                                            if G then
                                                                                                                                                                                                                                                                                return G
                                                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                                                return true
                                                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                end
                                                                                                                                                                                                                            end
                                                                                                                                                                                                                        end
                                                                                                                                                                                                                    end
                                                                                                                                                                                                                end
                                                                                                                                                                                                            end
                                                                                                                                                                                                        end
                                                                                                                                                                                                    end
                                                                                                                                                                                                end
                                                                                                                                                                                            end
                                                                                                                                                                                        end
                                                                                                                                                                                    end
                                                                                                                                                                                end
                                                                                                                                                                            end
                                                                                                                                                                        end
                                                                                                                                                                    end
                                                                                                                                                                end
                                                                                                                                                            end
                                                                                                                                                        end
                                                                                                                                                    end
                                                                                                                                                end
                                                                                                                                            end
                                                                                                                                        end
                                                                                                                                    end
                                                                                                                                end
                                                                                                                            end
                                                                                                                        end
                                                                                                                    end
                                                                                                                end
                                                                                                            end
                                                                                                        end
                                                                                                    end
                                                                                                end
                                                                                            end
                                                                                        end
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

-- ==================== MAIN APPLICATION ====================
do
    local BG = {}
    local A, CG, D, DG, EG, FG, G, GG, HG, IG, JG, KG, LG, NG, OG, P, QG, R, RG, SG, TG, UG, V, VG, W, XG, YG
    local _s = 274
    while _s do
        if _s == 274 then
            R = 39
            _G = 1358079501
            KG = {939733615,380813523,511652843,1585119752,363881851,_G,1661852539}
            P = G
            GG = G
            _G = E.buffer
            EG = _G
            if _G then _s = 399 else _s = 204 end
        elseif _s == 399 then
            _G = buffer.fill
            EG = _G
            _s = 204
        elseif _s == 204 then
            _G = 268435456
            G = GG
            W = EG or nil
            OG = G
            EG = 413112252%_G
            XG = G
            JG = buffer
            if buffer then _s = 58 else _s = 87 end
        elseif _s == 58 then
            JG = buffer.create
            _s = 87
        elseif _s == 87 then
            G = OG
            _G = JG or nil
            QG = G
            RG = G
            NG = bit32
            if bit32 then _s = 199 else _s = 60 end
        elseif _s == 199 then
            FG = bit32.countrz
            NG = FG
            _s = 60
        elseif _s == 60 then
            G = QG
            SG = NG or nil
            IG = coroutine
            UG = G
            if coroutine then _s = 443 else _s = 477 end
        elseif _s == 443 then
            IG = coroutine.isyieldable
            _s = 477
        elseif _s == 477 then
            G = {[R]=F,[L]=D,[V]=KG,[A]=W,[P]=EG,[GG]=_G,[XG]=JG,[OG]=SG,[RG]=NG,[QG]=FG,[LG]=DG,[YG]=CG,[VG]=(IG or nil)}
            _G = false
            R = {false,false,false,false,false,false,false,false,false,_G,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false}
            _U.u_L = R
            R = "0001000013Y=y</1nyy[N>D0002000021S`q8`:<mrwc<SJIm\"H~_x0003000013BFv=)Fc/NeDoA0004000017<ZK%lA`*frw!X=eS@0005000023PtD^oNg9*!>l|nV8ilqZTxA0006000012]U8@eMt3S:IB0007000009Lla{WK]<F0008000016[?au^T+W.k^?Xlo]0009000013X+9Y#C}fHP9>D0010000011.|HL3a#Ts=X0011000013/u0};Igx:l^$C00120000124S8)@]~3mnOB0013000009}wW9;]sxP0014000013Z/;kt63G,8@+D0015000007@c:6*)B0016000013qP83v9PV7AZPB0017000013x.ug3cjMK7iNC0018000009eY#65y{2E0019000010Z9xgtqtR6s0020000010,={Q1e=B>r0021000012laa@;Na)39EB0022000008Lasv99gA0023000012.i.&[Vhf]`YB0024000046(Hly(`FUf1bp:(EF4CRa=>^[vz,u<aMgIdK~O_B^BkgC[B0025000024p.8!XBq8]zhWal1y@Xdu!:lE0026000009;xyCUPXbB0027000012I_/u7&ETtbjB0028000011yr$E<zR0y:m0029000010nD4&T{0E)m0030000008s>{L}a6C0031000008+&>9ZJgE00320000148l@MWLo&Q6AsBF0033000020nvow^~[#[#ptxH7M1s$F0034000027Dn@#HW$iA`r(KL<3/c;Nj}w7s[t0035000009H`~GLBK?A0036000008(jD#HF{D0037000008%wWT|^,D00380000098H?5Rx]*F0039000011@dU/bTLTO!A0040000007F3~G87A0041000009v#Hk!luNL0042000015,nor\"p6;/fkk><K0043000008d=J,$3QB00440000074x<g7yB00450000089ToOBKnF00460000135Kw#X?O,B*X`B0047000018)Ixp`1J[\"OokG?BMIB0048000010iNp*XU52SZ0049000010U/NBSCneLo0050000029Qa|_AK&Ns_]:C;&O<Ft+GCTuS[k?A0051000013vz\"=T_wOy0gdB0052000011BmqO0|)7n!:0053000013!0eCmTzPE5vBA0054000007TGUMcLA0055000012F<auQBL+z8DB0056000021m6+qT$:>N19Rxd(M;c<bC0057000018A;AT~GfvxrdXn8/niA0058000039u5<3,+tbFw7]b33kDVD3pwjc+;::BgZ4uiO|h*A0059000008mz9(6z7A0060000014~rFZoq4.+cgHfK0061000004ah/K0062000008Z#3e08=D0063000018!c$i7EglBY.Bf*CldC00640000169>2BuxK>7D65aK(m0065000014/Ono7ku^G((pqC0066000004LQVS0067000009:>Zuv8UhK0068000007&wM1;<B0069000008R;rm.eSF0070000023Bxqd_0V+\"|C5x)&4Zs1cu%A00710000141o1@B#qoNc^!9C0072000029S?45|w(kd#Ce`X/=Gq(]>UufS9l`D0073000009;t?gA9(cC0074000034[854;_K6^!*}i)@>BeHDTSh&!|\"y,^r@`B0075000016jn2W}$rGG\"|+c)ZY0076000016VNlMk3/c\"oaF^.:k0077000009ljy^2p)jP0078000009zMRz7%@>L00790000118>!S2e&~FU10080000019{a9\"L5R8,?Hgk&!G(PC0081000015?!xBC\"FgCp__XqH0082000009_`2^Q,]BN0083000009qmBq)D\"zL0084000023wRJ|wFv^Z9QsQ;f*]|%mSkB0085000023Ht=s=|V36(EWl`GV}8j6KvB0086000009SNAGLib2L00870000183J2Q&mAeVLih.+te!A0088000004jP_G0089000005X*9`H0090000009F6SKlW={L0091000041m:U_EH2SgbrP5d{6YBaBH;3s[?5pszZp!S{mFw+iE0092000010e3|7P?dw5m0093000005q0ss20094000013bNTal5=XHbgjC0095000029T/5oBtfmv95\".^iZXfd+f?!pgr5nB0096000009*Vy1GQocP0097000053$K[)t,N/BQbZHL74A{NeJ?OUbf#`@Az<b,4^&+fd+\"{q|G(6pfL2N0098000007*RKt.DA0099000008(rUFQ=YB0100000011b&Rb_I~<Vkb0101000010l&hG4mT:hI0102000008kI_|3[AF0103000005Fov.w0104000013o>cL,$j`39D%B0105000014G1+L211QJdCw5F0106000004xW@E0107000024j4#T`x1eVNFGo6g&FU#a6OzA0108000008c;&GN8{E0109000008+~.aa>^B0110000029_GTDL<>T>tr}GU{Iy;`*ud]LDfMbC01110000219!:x;x>xij\"r;5s~GH5JQ0112000004;H{D011300001066i3X,~NON0114000011d.t$A.U8H+i0115000012)h\"o~&t0]{EB01160000095:sw|!8kP0117000005cC;Dw011800000719+3kcA0119000009~vR4?z+jO0120000010E}M%Wh6rpc0121000008HoI.+y@C0122000004JEZA0123000025Gp)aC\"^(yIM6)[FqTJXKr);kF0124000014~CxOV|AxDhW2)J0125000005,bL4N01260000116[^Cib^u4@F0127000007v~=DQpB0128000019&_Lz%e[(}oapHCo(1wD0129000029pjl?v0$>gWN~??jkE4JX*6x;WU6xA0130000018U{]}^$5tYE~fmO@UkC0131000018O#&a|S>xsh[~]54TEC0132000013@x*2OAZH)D@1B0133000008cNnv@nDD0134000011$(xpBrXY{&D0135000007J$Bh]JA0136000011DMHVs>W468b0137000004Oz$G0138000011d]vet_nHTx)0139000015){X)1R@/pl\"+}:L0140000016ZW$UZk?yLFsx$N#a0141000013l$d8e{bkK!#_C0142000009{;NlLzb8M0143000010%buP9^qg_T0144000029*&0y^j\"+Z@/b`7WfB_T(M{DVW#L)C0145000010~WM@T/&rUW0146000014K5=u@N#;@k;?^B0147000009H=4a|!nIN0148000009#p5x7?T@M0149000009f}o]6;2!E0150000029.M*x?3L7fqaYv>T1s]BliXIv[i(}A0151000011SyWCNc]\"Sem0152000009j9mM:WD6K0153000010o9JkcZ]#iU0154000011BoYQ3_u1?W_0155000011Y;=,e:UE^Id0156000010A7GymOe7(b0157000008;161B0dD015800006139x?d4\":_zE}Xy\"P/bhSp_PLqUf]]Pa#Ilp3b:Be@IQS,o=L{dkQBcWFC]geB0159000007cd,{jnB0160000011rgHKM?o,O/D01610000087(,IP.hF0162000025YSe!DXmJF!g[6cYF9%9xxT5pE01630000294,~FY<:<Fe~9[G/wmsv5t*{,J/NFD0164000011[D5;NIFF`#Y0165000010W4_QZ^s_RI0166000011G!=wrVn?u~b0167000013{QueW~<ULkM.B0168000014dC9@nG#1$y(!nG0169000014M3+0mNr+:a}C*J0170000020^t3Oo7/(]<][67Q|ExBB0171000008_?:<D<\"C0172000009CB1{B_oRH0173000008HK?M)miF0174000004Xx!A0175000023H3A(CJ\"H74~`fj=q&264uIA0176000008K}]|LB5A0177000009?d,xdVR[C0178000009p)gR\"lk{O0179000007!QjfKYA0180000007jihKMHA0181000024*.BY5yy8MEi$a;BzPsjuVw6A0182000008f@/nTd;D0183000010+&[%\"YvRDr0184000013>J7B34zDr/PnD0185000008Jk@b}0iC0186000010VJRRaMc/nH01870000052X01c0188000020<p+c3&A6@%(xs240Q{iB0189000011xzXNaf(mA380190000007W}cNJqB0191000008.6KF%UdC0192000004{hgM0193000014xl>%fR#NIyJ=1B0194000006e4PAKh0195000011#q2guYG{K.j0196000057AN_!aE~xI.cdv30i^bO]kq@o4/#0ltksWv>0Q+}>)R6IEoJOjn,]i*X@D0197000011)BT?&qrjCc00198000031o0kzL7M!tqxAe&XJBIDZ_F8{YqUkKJP0199000020xnZycTyy;C/1=v/`{RLF0200000013a;uV2,C1;4C^C0201000008O+5tXa3F0202000009)}woO>FgP0203000014,l?]L@K~Sn5f2C02040000086Iix{vlC0205000007Nmj#*)B0206000007z.W4.2B0207000016uNW,^gFdgrz0J}Q|0208000007,(tgW_B0209000010(9zY`*TZ<L0210000011P/}rV9!)y9.0211000011IlsTI=?{S$.0212000029Y)rk1:_x{#?#)u(sHLZ&rxi,`ScsD0213000009b8wp#hlUL0214000008zYpLc:3A0215000011}BL(f?,4b@|0216000013FG%#3v2I!oRzC0217000012NodMYV/Yy?iB0218000114M6jZ;M8wT_XX+)f&y6eb*:h]v|/fK^mA&giSIkxqcOKnJ*7$@CtJfzMmi#`aXjv%JzA*J=D$Y:g#q#ySwPAx}N@CjW`lLu{Fw>U9hx%Sk]qT~_}3WB0219000008Z_l[{2AB0220000009z`P3V:!GO0221000008S>J4p_\"A0222000010:Xc%1!V^#V0223000014*maywceiYBwdJJ0224000020h<(ofcB}gZA[$7f_w*vE0225000010\"b.VO3NUob0226000018f?,2I8UDHT(k?QkIBC0227000019l%)SIt>U`1%GIW%}u*E0228000013RtX3Afta/vL/B02290000146(`LV*_@Z1+3)D0230000008s9>AEUFB0231000018bh>oYl,^A,I4W_aw8B0232000009[KMpBcKjP0233000008Ak<`yk9A0234000013*~W)AsH*vWj]C0235000008wNu.prkC0236000008)42V<0?D0237000009L@.:Dsf1K0238000012dry{s6P^*ggB0239000041p9o~R<&xX<|!c6XtU^ICQuew)X_?.&}xjoC~$A@PF0240000026|P?HU,u,CmKY8,bEFG>_T,`JUK0241000008p@*1_R]B0242000013fjjbI0RN:tc~D0243000008HSzhq|)B0244000008}lb1sxQC0245000039RR~#@rh^~pzDdKSiooNbB9ZlvB1|\"BL[/^gqloA02460000103%?jBT7FAK0247000014&f2jIG@7I[f85A0248000011GLW6cRI~y%)0249000010FAdM1hY}1B0250000009J7{ZnrvuE0251000040WpE8lx:D6HF4[*REw)s]e?!@ituqh++g#C>PhnVF0252000008,4ZRdtgB0253000018LH+$bkMW$a{d;9/@uA0254000016u=@{k=VvCm2C%92;0255000015GnVe4_$\"RP).p<M0256000008+i|^tyhC0257000015dT{o_.bYIc2)u+H0258000013_Gjam)Gp|<L2A0259000009JHSWMb>nJ0260000015}<bDYEEQI}W}oOB0261000020`jjx`H]#P>@BF}cOtVSK0262000018.+5gtMAaz,vF;<REtA0263000008@XdP9O3B02640000146p:Lq7n<]<r,IA0265000007W}j</?A0266000008vv^,~RTD0267000012)FWBd5nn,=bB0268000008Gd^%ynLB0269000009t{qPsXMBO0270000026woUgbEy]x]chZ[%E7jQ+g%1Bqj0271000029`/_Lu+u/:%.bk}x$<2)H*T<:5G;(B0272000011/%z}%[f%[(c0273000020S]$lP_nzrB(aeCha2taT02740000118,AV$?M1~^n0275000013gn.q;SkL4ILkD0276000012aB>R?Y+8;}eB0277000014vh\"XhAV>eT!IID0278000013r#(lpqZ)V1[iA0279000010wmDV%(?{jA0280000013V>&2*({QZ!hdB0281000058MWw*8RiJ_U}o@iaj&t~=^ef_7nS(OHCotaJ]%:DSCUUYg;GoFL*a9Ia[:b0282000020K>o|%mgxj9s})mD4&DYQ0283000007\"a;sCfB0284000016Km+CSn],NWcHuKP^0285000008YQo{RDUE0286000021ch/H[6/$e0RgCJ6d#.MUB0287000004ownQ0288000011NVTrSfG`Oq$0289000009hz|RU(lGM0290000009hg*ijm&sK0291000013Bwe5z{OR9AayB0292000008YK4%YzBA0293000009oj=1~if_B0294000013Ql;N7rmz|92dD0295000013d,rh7dUox8QRB0296000013)vY82)vlhng&B0297000004_<VQ0298000004TL*L0299000010]Zs(=U2CzS0300000010g`$ZOiH6hk0301000010XdAyxL=dpi0302000010s}1,;UlWbe0303000007~Bj*!8A0304000014RRB/qY@u]skxiC0305000018abt+zL*r;#5v/u{VWB0306000011V`yrC@eJL~E0307000009<sg#p9.QC0308000016s)uD1m;X?~]e*r`D0309000004\"q|D0310000007WXTvTyA0311000020{GuJ7ZeOv1~j.Zx\"j>kC0312000018wZ/Pa:Z|#ZeQ`9e4YA03130000094YVbgo6~K0314000008W^`SrPRE0315000023C_!28v_p<!JyIFY;AF{%glA0316000023%KI^F!4]_0ZyJ3w;W@DJe0B0317000013@YV&g.<[OhT=A0318000013bIElP8(0#H,,C03190000118Xv(gBVzD#q0320000016k=hIM.wGIdn(0c_X03210000099IW#9~DBC0322000010lNrtL?W);J0323000009c+_76wm%D0324000013N)QE=`cT@4xLC03250000452TI$.R)FEpTH9t7)d02fH0NDO.cu3oJ0Z4]DvtS9DPrIA0326000007ZC=CaCB0327000011@]K|.PRT)0y0328000009Qjy50B!mP03290000141v!FlvC3*)mbFI0330000008Aqy$}m>A0331000015gUlM;xJf0,%,HBf0332000052a`2vp7Rv8{LCCu\"4.Rj}.6<>t4jZDh!;?t2}A4MEvmq=>`(*qWCM0333000014je6TVuXwnN#wCB0334000004Ck5U0335000013=m3ai:Wpl78vB0336000012KDtvp,=Y^reB0337000008=}0Y/6<A0338000008do;FS*QC0339000011CDWNqlpBV],0340000009p1gUxM_4F0341000013~)8|$G5!);%OD03420000117VRAR(#n+fn0343000013w!GP>m@).l3mA0344000011x61KZ9s[9pu03450000241>vE?Q`s+(?X7jvSfat]m_uB0346000008gDM5;@(A0347000011|T&5AnJHw2l0348000020Y7[,|As&mczdv];?{9pE0349000007b?S[hTB0350000004Q^AK0351000009/,lS);_?M0352000008G?19077A0353000027Y)X:J%bp)]U3h.CXWlJ%mZsZjaK0354000013++$rY>}1R`CzD0355000007ed[5qMB0356000023gq)u<f/(QT>WQ%gMlOD~bnA0357000013dK>:d\"kfpKwtB0358000007~_rv:lB0359000008JFFKekCC0360000015sb9R`xkIhxb~S4V0361000009_+P{s2{]B0362000019?+zj98bmrvr3@/9#P=G0363000010:2I:5dNh?p0364000008|Wui>kPA03650000098yOPhP7nK0366000008^i#7uRZF0367000008~PNZ|HGA03680000136|M,#SBydKKqA03690000114qSomW(b.*P0370000007dDYsH{B0371000011H`tJ#s/4h770372000009&:TVGEQ9D0373000020,,u*g&(^YO,K$M~uht)U0374000026n_ciXh\"Gf4[K+b})lC1P6L4oqX0375000009!.,:NB4bN0376000010TP9j238%`D0377000008m{3y3cbB0378000008kf+P61$C0379000007#$\"|UjA0380000014#MX;]kn)O`J9RF0381000008bnn/BVqB0382000008EOH:v*GC03830000096v|[:`TJK0384000010TDZl;U(/<I0385000012kiS`G@g^:+kB03860000132kAUpgIdb(3~A0387000023|+pPGC{.Z_e~E1\">uU67OyA0388000031G\"aZh>wuOJwfG*hmZv}v$vnb[H7_u&L0389000042h.>97A9CGf.;j,EevqSS2/OUS*c`+y{k,O<88/`#!F0390000008c,iJ)eDF0391000010;d`MM9HW~O03920000103%xY9}Wg+h0393000009MUE~fXW6J0394000018NRkj8!kf5uV&8JW98A0395000009NDp<jh,:G0396000009SaI2Mk?eO0397000023ct_HLDF@^Oc/#R1;sX7L:bB0398000007(f#NWvA0399000008^z?!bf5B0400000011*~=Gq[.W}iJ0401000009R6Lp9>i}K0402000015\"{:av6rFBK?&:sO0403000006T;=bQ\"0404000010t_5Y2dS&|j04050000096v=0lP?5O0406000013%17OIk`n|=w?A0407000013_:b]IvqcJzP6A0408000011N3e.E}>\";.A0409000009YT@$i7?xB0410000029F[otS=IP(#Y{?1(Z.[RSX6y(u3d9B0411000008*2}1G?>D0412000015!Gpq`P,9Y9|8W9L0413000015>S%nIY(AmKr,PFD04140000489J|Z#!qr_lN/azbYkgduxI.IVc6xscx/qD3*7Y[T(!N,oJm80415000008O!_{0piF0416000021n}Uu]W`|ePN{NLFMR&|Ps0417000009kI~Ll]>eA0418000015I8kc8;WgW$t,vpC0419000007v]Rx%NA0420000010S6/YD+=ZoK0421000007WVwE:@B0422000053`$&Bd%K4HObbgmF2eKmJbkbU>;InJ\"]95Q.tf_}7jS<4W|0<r9LFB0423000011|VDoxr:/gGi0424000011En0V]135?~504250000092gZcSSY9G0426000026zYeYfxP:7O?]R86^Oy9[fLt21W0427000014{w#k<5uv`SaWDL0428000017Tv[\"ih{q><YkI3v`A0429000008jTpNa^tF0430000046Rf}4?r[gXpZf?Z{;izC%9G*ZKqr<n9_[Gx$usMdx<l+#GD0431000012&anle4Nb:wSB0432000008S12`VbTD0433000019qKw58^ebr&[m{he%+xA0434000005l,(gZ0435000014K9FJL!*{Uof~,E0436000004>JNL0437000008uC4^FDLF0438000007*qI2WFB0439000008If3AeWBA0440000007YSd8[0B0441000013q\"O2~*D8Fx[gB0442000009!$1]qKWfO0443000009to>DF8}+N0444000009^}q3aX*#N0445000009)23VD85rM04460000138Lb+X7)K2h$LC0447000011bvX^N{L\",Dl0448000009>1f{h@%WD0449000018}(\"#<)yKA<1Ppczp\"A0450000008!e{8>r[D0451000009l<gXSjt=F0452000007OUz%o=A0453000018P2/eV.+D..&o}r6zWA0454000008$S@ue#9C0455000023|:Btk]=jt:p<BS.ijg{j<$A0456000011I^Gtwp};NTh0457000014Z?3^.FNKf8),mJ0458000013]gq2KuK`D;(rC0459000009P!e<wy{fH0460000014:YtS.iQjBi?`NA0461000009ZuIWI=O&I0462000085g(\"bT+T^8GEXw&y##}(m4=uJfLvQTNkmvYmB1g!WM^?]P*ZnvMIIqY@JZ/xP>aJEH<Pw[;,}p7/hX^neTr*_80463000011$C91MRvdIdK0464000008arU=s)yC0465000009jfH_HRk7M0466000013foFn*<*Y(7@AA0467000037S!V.Fn>UD(&<N],^;7BE_k)OvC7nIL1;,htRf0468000013wLe$F&98xV\".B0469000009FCWk1}h%D0470000009O^bK],22O0471000019t.GY$QLr{2AzdjO\"x!D0472000066l/,28&NOq@)kJf)~fb+%cE^+ITb(]]Oy>sWwIa5HFk7R#c1a&VR%<2Bm.:57%/~=lC0473000013m*HRXOV!$)=cA0474000007VG]{F3A0475000012DxVgy.dd,jJB0476000014n3x{>#06m@/?AF0477000008A.R:CGiE0478000013RqM(^DIhP=$&D0479000014=:|O7+%**zY9MG0480000013t<b\"e>E&4n}GB0481000015L2dKQoZ+?V|<P0J0482000007Uc9IvqA04830000084>8&_*_B0484000009?i%<Q0?PD0485000011HjN{sdjA&e70486000004`uDP0487000011k.VYmoO^&Uy0488000013$|P&F32ic:Q<D0489000009CE5bvr;BC0490000020K4l]8OSmFJ/odSh}8k?H0491000016D{.?L8HVJBl_qe@D0492000008P85dpurF0493000005cXRV#0494000013mvVF_=zH04S+A0495000011X.d!uiOw?Jz0496000016$K2n(aTdTvxz:k260497000014pMt0SYvuUF^m,I0498000013C3NsrOo)MwHHB0499000026aWqi6NL=^cIIJ~N,5bu9=)B=8M0500000016jk}9oO8[ZzXu}F4l0501000009bKYTA4P<J0502000013E&[iKLibPz+lD0503000013C?m~g(ykT{BED0504000005z,)rq0505000016.=Ds_,v!t7QH2E&i0506000052DB1qup_M7LRpo0,M;:ZKKCJz!gkVCZRQRIh=#urc|m(eDqi2[azF0507000015xHo&fk)>*Uf;]YT0508000015h?Q:Amle^z|LloS0509000004OQzE05100000077nEa{DA0511000022kHuShT;\"Mb&E#0;0`f]*Lq0512000009wt6aBYHdD0513000009<Z@ID3&lD0514000024Z|XMe:X[6))PsNS`%Ra#LLxC0515000009ipG0,O%FA0516000007r<;[97B0517000008b6e?a`RF0518000013Ij_4#U(23tGEA0519000014#ahS~<.6Rs{BVJ0520000008boFRZ/_A05210000127n6!%k7JZJjB0522000009+LZI,KL[K0523000008iJJX@CAE0524000016<~0[mM}qietM]U_y05250000157`/@_/6I@wKUF}b0526000009D~JkX5a(N05270000094QItsVcwC0528000004/dBD0529000008lIE]]`xB0530000005i,K[q05310000111:$,m>5.j>m0532000019n:V>LBBIdNYQlpQ^S8G0533000010l1TE>JjH%I0534000008gyAG,29A0535000030>`Vj<]*u(5iH{~%LPkm;L{uVb0>vHF05360000188c9O9[T]`}n=R.p_LA0537000009eXDu[Q.1A0538000018;?4gAF}Tlr[{!W#9iB0539000007m{2$k7A0540000010!,|5|~.yrL0541000004+&0I0542000008BQjf&K/D0543000018lG.~zuFF@q:z+mummB0544000007{GP:qpA0545000015kj8s[~{qIb$?}NH05460000097;<lZX#ZL0547000011mQ`zM,6Wpo{0548000009DS|RD.>?G0549000011Ypt`G2OQr{?0550000010xTTwop%|_N0551000007j)<_o]A0552000013A!d5yi?D=Xz$C0553000009/u)=)m4RL0554000013ygchko:!4NbWB0555000009ZXQOEj4vH0556000029{|98BCTxv};NGT4jO{r1V=ki01AsA0557000023e4Q>YqEz&mV_0IUl&VI#.9B0558000003xYH0559000009NM~j*(G@D0560000010b`nf(wlS%a0561000014!!=yygof)1fw~E0562000021zaW[vfD3_vOH`H^R*.=;B0563000035(\"/oDL}I%33{eGR5cE8^Y$WPBTyK>MtrS1C0564000007D00|8hA0565000014MgCb_z6CZ}+wnA0566000009Vi#<ZE=OH0567000008]z4a?1NC0568000025}Jz[j*Mt/0f*>3h/F#r.OxY.F0569000015[|bL^pJMP}Nf4)T0570000004d!wC0571000024c?@y_*):F{ATS]$xBs>_NaLD0572000008hRAz]~;E0573000014p=Rj.BVU@nf(PB0574000013z>yQ6B%f|l6WB0575000008zM\"Q?1<B0576000010Iwt$d3<R>c0577000010qpo=EZMt>c0578000011dL.@]pRVvnw0579000029lssI|4(VWKU]sYaK=89CTi3,+rXBA0580000068h$(e+X7d8bsQA=|epPW>btTcKN<V1[e}2VzwadZv=<siU?yP~Z5knh~VhT?>QZCg3R,S0581000020h/YW]LkV<3EUzkFWG(?N0582000004#T_J0583000007|7X<FKA05840000152_Geb(?+1;qVpLa0585000010.$jEo!RybS0586000014QC@(9Urqp^Q($F0587000010h+3<vf_MCN0588000010IU|Zqd/{7R0589000013|>yrqN*tS~WRB0590000019#5J^h`$6;%DMK)B~^hE0591000004qehH0592000009yG{$}iVgC0593000019a)wFCD@oB@?$m3fX=NF0594000009;K\"fxOUCI0595000013E8>^1>\"giUy]C0596000013>iR<;K.z[w}kD0597000009p1vcT{;RL0598000015ij[O[//715*q+!P05990000129~RM}k19J)fB0600000008r7ELv}1C0601000007f3~At?A0602000014<+egrTi|9NC:lF0603000013R`YegGn8hQX)C0604000015jiYUf03mYz+y#1D060500000885%eZZvF06060000099%!1FUC@M0607000023Sm5a|WEy6$Uf2S,gy$v|bwB0608000007Wm6HAlA0609000012Rg<G$Z4:5EkB0610000010NgGc%GX#\"k0611000007HS;;PoA0612000016z|#_`w*Xo>{9P\"eV06130000181_ezM$)kFV8J9uE2aA0614000015a2pzz*y{g1,9;&M0615000019e[Eqw60`]A)Duhb^?0C0616000009r/18+9O_C0617000036Qv5<;rl$95WdpuJ\"cFG2J$Ed=M,F|8}jltXD0618000005%p\"nT0619000028!1EU?#\"w)c<<gTK93N0IU,OIM5ZB0620000024X&KkvM>s|>=[DD?rl^HhmIwB0621000019?y{]4iNQ5Iv\"[9+0~4B0622000013~=99H[qqE`GqA0623000008?%B@0JcF0624000013KoUbUfbn8KOVA0625000010Jw70![c>Dl0626000013ygA[1{m2WT!)C06270000087*m5?/4F0628000014})czTxkzz.B.UL0629000007:RlF~EB0630000010WD(+Q.YoeJ0631000008>=v.XLiE0632000009Rz9/,U^ZL0633000010wJ>p+$#i]H06340000122~IZ,H*[e~IB0635000009v/eEY]SDG0636000010V?ByNDnYzi06370000110YtdoQh2hz60638000007E!lm&KB0639000009&%n4V&%4C0640000018oxDf8!e+Sf_$vQF3LC0641000009Ak`a*R.UP0642000030/+q6(hJTQ]FOUg)+65!eyR<wC*1~VE0643000013Y}[sa7S_A[:.A0644000008:Y^c3C,B0645000010aWALD|+,.Z0646000015a8!B,$cEMd~xlCZ0647000024;iO866$J4]d)(HNKOETo[E&C06480000075BOovgB0649000008IL)vF%FA0650000036~qhv[08$\"tAOZWFEa5,2,5lhp4`V;^ATrorF0651000013s?&vA?46{YNvD0652000007J:!+WzB0653000013iuyqmv!)}}R<D0654000008aLua}#EE0655000021t*ql07@zxa:2/JYmuF7@n0656000009lvdV,mlFN0657000007@ic=r@A0658000021CAM+q;gN?~K11Pe=%;],U0659000010sxB98%>owA0660000010W>o8P1,2\"V0661000014jF*33I[|pUKh!F06620000204:`nultKu6Lv2Eg4{zIH0663000018\"3@^}wyGoF}|!Qm~+A0664000013BYd?LkJd`a3QD066500001806%nNu;|qYyshiJy}A0666000029dY,??e3QJ^UT4G)b]EA[q6mz4YmoB0667000004T7qM0668000014f$^|fNFomd74,G06690000098=bCq&6UO0670000007vCE2q]B0671000007]kwL.JA0672000008.?x}~4kA0673000016T,6}kSWDr|fYhC1606740000085gq)=OaD0675000007IYMP6PA0676000004dUaQ0677000019Zpu+fJ)qAZOo:oT4NlA0678000008hpXa&4&E0679000013qr3z\"uiQwSH|C0680000013S6:72x21{ndID0681000016~O#G|tss55tvQa.l0682000005XG>so06830000133*vp5P/q.p]WC0684000009Ewi~bx,9G068500001118$PYe[kShO0686000012?;z%l}5_J2fB0687000007G!CN0BA0688000008mt*|ngcF0689000008b.6PID*A0690000014K)5xCogva7bs6D0691000010K%6`eZ.+Ee0692000009TjmCkFTFJ0693000036q=&w;y=05+:KVOu`vQ?2yT*l7Ux|MP)MECBV06940000110:M*.%~E#@V0695000008hFwepY7D0696000008#g\"EFQAE0697000013V/[s;+0!,fJqC0698000009\"2A)e6PxK0699000016.0`D\"vlMpeCqGqcK0700000019PK_Q7>vt\"Yg}^iQ6XZE"
            D = R
            R = _U.u_L
            KG = D
            V = R
            R = string.sub
            A = R
            R = E.tonumber
            W = R
            R = 1
            P = R
            R = #KG
            EG = R
            _s = 234
        elseif _s == 234 then
            R = P<=EG
            if R then _s = 337 else _s = 187 end
        elseif _s == 337 then
            _G = P+3
            R = W(A(KG,P,_G))
            GG = R
            _G = {A(KG,(P+4),(P+9))}
            R = W(table.unpack(_G))
            _G = R
            R = P+10
            P = R
            V[GG] = (A(KG,P,((P+_G)-1)))
            _G = {}
            P = (P+_G)
            _s = 234
        elseif _s == 187 then
            _U.helper_10 = function(arg1)
                local uL
                uL = _U.u_L
                do local _ = {}end
                do local _ = {}end
                do local _ = {}end
                return (uL[(arg1-4273)])
            end
            _G = 1
            _G = {1,75}
            EG = {{_G,700},_G,{76,700}}
            GG = {ipairs(EG)}
            A = GG[1]
            W = GG[2]
            P = GG[3]
            _s = 245
        elseif _s == 245 then
            P,EG = A(W,P)
            if P then _s = 455 else _s = 8 end
        elseif _s == 455 then
            _s = 414
        elseif _s == 8 then
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            _G = 123
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            W = _U.u_L
            _G = E.math
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            _G = string.char
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            RG = #W
            do local _ = {}end
            NG = 1
            QG = NG<0
            SG = 1-NG
            _s = 382
        elseif _s == 414 then
            _G = EG[1]
            if _G<EG[2] then _s = 350 else _s = 548 end
        elseif _s == 382 then
            SG = SG+NG
            if (QG and (SG>=RG)) or (not QG and (SG<=RG)) then _s = 3 else _s = 210 end
        elseif _s == 350 then
            _G = EG[1]
            JG = _U.u_L
            OG = EG[2]
            QG = _U.u_L[EG[1]]
            FG = EG[1]+1
            LG = EG[2]-1
            _U.u_L[_G] = _U.u_L[EG[2]]
            JG[OG] = QG
            EG[1] = FG
            EG[2] = LG
            _s = 414
        elseif _s == 548 then
            EG = {}
            _s = 245
        elseif _s == 3 then
            do local _ = {}end
            FG = W[SG]
            if EG(FG)=="string" then _s = 155 else _s = 120 end
        elseif _s == 210 then
            _G = nil
            _U.helper_18 = nil
            _U.u_W = 2147483648
            _U.u_P = 1103515245
            _U.u_EG = 12345
            _U.helper_14 = function(arg1)
                local uEG
                uEG = (arg1*_U.u_P)+_U.u_EG
                return (uEG%_U.u_W)
            end
            _G = function(arg1)
                local N, R
                R = _U.helper_14(arg1)
                N = R
                return N,((math[_U.helper_10(4305)]((N/65536)))%256)
            end
            _U.u_GG = _G
            _G = _F.fn_16
            _U.helper_17 = function(arg1, arg2)
                local R
                R = arg1+(arg2*2654435761)
                return (R%_U.u_W)
            end
            NG = {_G(356176457)}
            _U.u_RG = NG[2]
            _U.u_NG = 770373297
            _G = {}
            _U.helper_18 = function(arg1)
                local EG, F, G, GG, JG, KG, L, N, P, R, RG, V, W, XG
                N = arg1
                R = E.string
                V = {R[_U.helper_10(4782)](N,1,2)}
                F = V[2]
                R = V[1]
                L = R
                R = L*256
                R = _U.helper_17(_U.u_NG,(R+F))
                V = R
                R = (L*131)+(F*17)
                G = R%256
                R = #N
                KG = G
                P = (R-2)
                GG = 1
                W = {}
                R = 1
                _G = GG<0
                EG = R-GG
                while true do
                    EG = EG+GG
                    R = EG<=P
                    R = not _G and R
                    R = (_G and (EG>=P)) or R
                    if not (R) then break end
                    R = E.string
                    XG = EG
                    G = R[_U.helper_10(4782)]
                    R = G(N,(XG+2))
                    JG = R
                    RG = {_U.u_GG(V)}
                    R = RG[1]
                    V = R
                    RG = (JG-RG[2])-KG
                    RG = (RG%256)
                    W[XG] = (string[_U.helper_10(4535)]((_U.u_RG[(RG+1)])))
                    KG = JG
                end
                _G = 4812
                return table[_U.helper_10(_G)](W)
            end
            P = 20000
            EG = 1
            GG = EG<0
            W = 1-EG
            _s = 139
        elseif _s == 155 then
            IG = #FG
            UG = 1
            BG[1] = UG<0
            TG = 1-UG
            _s = 358
        elseif _s == 120 then
            _s = 382
        elseif _s == 139 then
            W = W+EG
            _G = not GG
            _G = W>=P
            _G = GG and _G
            _G = 13128889
            if (_G or (_G and (W<=P))) then _s = 415 else _s = 113 end
        elseif _s == 358 then
            TG = TG+UG
            BG[2] = not BG[1]
            HG = BG[2]and (TG<=IG)
            BG[2] = BG[1]and (TG>=IG)
            HG = BG[2]or HG
            G = (HG and 10507181) or 2742897
            _s = nil
        elseif _s == 415 then
            _G = E.pcall
            _G(function()
                local G, R
                R = "game"
                G = E[R]
                R = "GetService"
                R = G[R]
                R = R(G,_U.helper_18(_U.helper_10(4358)))
            end)
            _s = 139
        elseif _s == 113 then
            _G = {_U.helper_10(4633)}
            coroutine[_U.helper_18(table.unpack(_G))](function()
                local G, N, R
                while true do
                    if not (true) then break end
                    R = "_G"
                    G = E[R]
                    R = _U.helper_18
                    N = R(_U.helper_10(4441))
                    R = E.newproxy
                    G[N] = R
                    R = "wait"
                    R = E[R](10)
                end
            end)()
            _G = _U.helper_10
            if _G[_U.helper_18(_G(4907))]~=nil then _s = 484 else _s = 340 end
        elseif _s == 484 then
            _G = _U.helper_10
            W = _G[_U.helper_18(_G(4366))]
            _G = _U.helper_18(_U.helper_10(4684))
            if W==_G[_G] then _s = 44 else _s = 311 end
        elseif _s == 340 then
            _G = {_U.helper_10(4373)}
            W = game:GetService(_U.helper_18(table.unpack(_G)))
            _G = _U.helper_10
            P = math[_U.helper_18(_G(4286))](100,10)
            _G = _U.helper_10
            _G = "tostring"
            GG = _U.helper_18(_G(4577))
            _G = {E[_G](P)}
            W:SetItem(GG,table.unpack(_G))
            _G = _U.helper_18
            _G = "GetItem"
            _G = W[_G]
            EG = tonumber(_G(W,_G(_U.helper_10(4921))))
            if EG==nil then _s = 98 else _s = 378 end
        elseif _s == 44 then
            _G = {_U.helper_10(4722)}
            error(_U.helper_18(table.unpack(_G)),0)
            _s = 311
        elseif _s == 311 then
            _s = 340
        elseif _s == 98 then
            _G = _U.helper_18
            _G = 0
            error(_G(_U.helper_10(4477)),_G)
            _s = 378
        elseif _s == 378 then
            _G = E.math
            _G = _G[_U.helper_18(_U.helper_10(4858))]((EG-2))
            if _G>1e-05 then _s = 498 else _s = 239 end
        elseif _s == 498 then
            _G = _U.helper_18
            _G = 0
            error(_G(_U.helper_10(4511)),_G)
            _s = 239
        elseif _s == 239 then
            _G = _U.helper_18
            GG = game:GetService(_G(_U.helper_10(4862)))
            _G = _U.helper_18
            JG = _G(_U.helper_10(4416))
            _G = E.tostring
            _G(math[_U.helper_18(_U.helper_10(4287))]((math[_U.helper_18(_U.helper_10(4319))](8,2)*1000)))
            KG = JG..OG
            _G = Instance[_U.helper_18(_U.helper_10(4887))]
            JG = _G(_U.helper_18(_U.helper_10(4798)))
            _G = _U.helper_18
            OG = _G(_U.helper_10(4935))
            _G = E.workspace
            JG[OG] = _G
            _G = "AddTag"
            _G = GG[_G]
            _G = _G(GG,JG,KG)
            _G = "GetTagged"
            _G = GG[_G]
            _G = _G(GG,KG)
            if type(_G)~=_U.helper_18(_U.helper_10(4875)) then _s = 13 else _s = 192 end
        elseif _s == 13 then
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            error(_U.helper_18(_U.helper_10(4619)),0)
            _s = 192
        elseif _s == 192 then
            if #_G~=1 then _s = 147 else _s = 421 end
        elseif _s == 147 then
            error(_U.helper_18(_U.helper_10(4758)),0)
            _s = 421
        elseif _s == 421 then
            if _G[1]~=JG then _s = 223 else _s = 161 end
        elseif _s == 223 then
            error(_U.helper_18(_U.helper_10(4458)),0)
            _s = 161
        elseif _s == 161 then
            GG:RemoveTag(JG,KG)
            if #GG:GetTagged(KG)~=0 then _s = 142 else _s = 229 end
        elseif _s == 142 then
            error(_U.helper_18(_U.helper_10(4443)),0)
            _s = 229
        elseif _s == 229 then
            JG:Destroy()
            SG = game:GetService(_U.helper_18(_U.helper_10(4435)))[_U.helper_18(_U.helper_10(4518))]
            if SG<=0 then _s = 83 else _s = 541 end
        elseif _s == 83 then
            error(_U.helper_18(_U.helper_10(4560)),0)
            _s = 541
        elseif _s == 541 then
            NG = SG*math[_U.helper_18(_U.helper_10(4330))]
            if (math[_U.helper_18(_U.helper_10(4556))](((NG/math[_U.helper_18(_U.helper_10(4473))])-SG)))>1e-05 then _s = 452 else _s = 27 end
        elseif _s == 452 then
            error(_U.helper_18(_U.helper_10(4904)),0)
            _s = 27
        elseif _s == 27 then
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            W:SetItem(_U.helper_18(_U.helper_10(4472)),tostring(math[_U.helper_18(_U.helper_10(4807))]((NG*10000))))
            do local _ = {}end
            do local _ = {}end
            do local _ = {}end
            LG = tonumber(W:GetItem(_U.helper_18(_U.helper_10(4625))))
            do local _ = {}end
            if LG==nil then _s = 39 else _s = 211 end
        elseif _s == 39 then
            error(_U.helper_18(_U.helper_10(4492)),0)
            _s = 211
        elseif _s == 211 then
            if LG~=(math[_U.helper_18(_U.helper_10(4743))]((NG*10000))) then _s = 175 else _s = 360 end
        elseif _s == 175 then
            error(_U.helper_18(_U.helper_10(4498)),0)
            _s = 360
        elseif _s == 360 then
            if (function()
                local F, L, N, R
                R = "pcall"
                L = {E[R](_F.fn_21)}
                R = L[1]
                F = R
                N = L[2]
                R = F
                if F then
                    R = (N==true)
                end
                return R
            end)() then _s = 150 else _s = 490 end
        elseif _s == 150 then
            print(_U.helper_18(_U.helper_10(4533)))
            _s = 65
        elseif _s == 490 then
            R = {}
            print(_U.helper_18(_U.helper_10(4693)))
            _s = nil
        elseif _s == 65 then
            KG = {}
            _G = {}
            SG = {}
            NG = {}
            LG = {}
            GG = _U.helper_18
            JG = _U.helper_10
            OG = {JG(4566)}
            _G = {GG(table.unpack(OG))}
            GG = game.HttpGet
            EG = {GG(game,table.unpack(_G))}
            W = loadstring(table.unpack(EG))
            KG = W()
            _U.u_W = KG
            KG = _U.u_W
            GG = _U.helper_18
            JG = _U.helper_10
            OG = {JG(4780)}
            _G = GG(table.unpack(OG))
            GG = _U.helper_18
            OG = _U.helper_10
            SG = {OG(4610)}
            JG = GG(table.unpack(SG))
            GG = _U.helper_18
            SG = _U.helper_10
            RG = {SG(4367)}
            OG = GG(table.unpack(RG))
            GG = _U.u_W
            NG = _U.helper_18
            FG = _U.helper_10
            LG = {FG(4414)}
            QG = NG(table.unpack(LG))
            FG = _U.helper_18
            DG = _U.helper_10
            YG = {DG(4430)}
            LG = FG(table.unpack(YG))
            YG = _U.helper_18
            VG = _U.helper_10
            TG = {VG(4376)}
            CG = YG(table.unpack(TG))
            FG = Color3[CG]
            YG = _U.helper_18
            VG = _U.helper_10
            TG = {VG(4690)}
            CG = {YG(table.unpack(TG))}
            DG = FG(table.unpack(CG))
            FG = _U.helper_18
            CG = _U.helper_10
            VG = {CG(4313)}
            YG = FG(table.unpack(VG))
            NG = {[LG]=DG,[YG]=0}
            FG = _U.helper_18
            DG = _U.helper_10
            YG = {DG(4554)}
            LG = FG(table.unpack(YG))
            DG = _U.helper_18
            CG = _U.helper_10
            VG = {CG(4346)}
            YG = DG(table.unpack(VG))
            VG = _U.helper_18
            IG = _U.helper_10
            UG = {IG(4795)}
            TG = VG(table.unpack(UG))
            DG = Color3[TG]
            VG = _U.helper_18
            IG = _U.helper_10
            UG = {IG(4400)}
            TG = {VG(table.unpack(UG))}
            CG = DG(table.unpack(TG))
            DG = _U.helper_18
            TG = _U.helper_10
            IG = {TG(4660)}
            VG = DG(table.unpack(IG))
            FG = {[YG]=CG,[VG]=0}
            RG = {[QG]=NG,[LG]=FG}
            QG = _U.helper_18
            LG = _U.helper_10
            DG = {LG(4672)}
            FG = QG(table.unpack(DG))
            NG = {[FG]=90}
            SG = GG.Gradient
            SG = SG(GG,RG,NG)
            GG = _U.helper_18
            NG = _U.helper_10
            QG = {NG(4429)}
            RG = GG(table.unpack(QG))
            GG = _U.u_W
            FG = _U.helper_18
            DG = _U.helper_10
            YG = {DG(4324)}
            LG = FG(table.unpack(YG))
            DG = _U.helper_18
            CG = _U.helper_10
            VG = {CG(4426)}
            YG = DG(table.unpack(VG))
            VG = _U.helper_18
            IG = _U.helper_10
            UG = {IG(4354)}
            TG = VG(table.unpack(UG))
            DG = Color3[TG]
            VG = _U.helper_18
            IG = _U.helper_10
            UG = {IG(4811)}
            TG = {VG(table.unpack(UG))}
            CG = DG(table.unpack(TG))
            DG = _U.helper_18
            TG = _U.helper_10
            IG = {TG(4288)}
            VG = DG(table.unpack(IG))
            FG = {[YG]=CG,[VG]=0}
            DG = _U.helper_18
            CG = _U.helper_10
            VG = {CG(4388)}
            YG = DG(table.unpack(VG))
            CG = _U.helper_18
            TG = _U.helper_10
            IG = {TG(4669)}
            VG = CG(table.unpack(IG))
            IG = _U.helper_18
            BG[1] = _U.helper_10
            BG[2] = {BG[1](4342)}
            UG = IG(table.unpack(BG[2]))
            CG = Color3[UG]
            IG = _U.helper_18
            BG[1] = _U.helper_10
            BG[2] = {BG[1](4596)}
            UG = {IG(table.unpack(BG[2]))}
            TG = CG(table.unpack(UG))
            CG = _U.helper_18
            UG = _U.helper_10
            BG[1] = {UG(4579)}
            IG = CG(table.unpack(BG[1]))
            DG = {[VG]=TG,[IG]=0}
            QG = {[LG]=FG,[YG]=DG}
            LG = _U.helper_18
            YG = _U.helper_10
            CG = {YG(4515)}
            DG = LG(table.unpack(CG))
            NG = GG.Gradient
            FG = {[DG]=90}
            NG = NG(GG,QG,FG)
            GG = _U.helper_18
            FG = _U.helper_10
            LG = {FG(4307)}
            QG = GG(table.unpack(LG))
            LG = _U.helper_18
            YG = _U.helper_10
            CG = {YG(4756)}
            DG = LG(table.unpack(CG))
            GG = Color3[DG]
            LG = _U.helper_18
            YG = _U.helper_10
            CG = {YG(4779)}
            DG = {LG(table.unpack(CG))}
            FG = GG(table.unpack(DG))
            GG = _U.helper_18
            DG = _U.helper_10
            YG = {DG(4559)}
            LG = GG(table.unpack(YG))
            YG = _U.helper_18
            VG = _U.helper_10
            TG = {VG(4843)}
            CG = YG(table.unpack(TG))
            GG = Color3[CG]
            YG = _U.helper_18
            VG = _U.helper_10
            TG = {VG(4371)}
            CG = {YG(table.unpack(TG))}
            DG = GG(table.unpack(CG))
            GG = _U.helper_18
            CG = _U.helper_10
            VG = {CG(4915)}
            YG = GG(table.unpack(VG))
            VG = _U.helper_18
            IG = _U.helper_10
            UG = {IG(4558)}
            TG = VG(table.unpack(UG))
            GG = Color3[TG]
            VG = _U.helper_18
            IG = _U.helper_10
            UG = {IG(4333)}
            TG = {VG(table.unpack(UG))}
            CG = GG(table.unpack(TG))
            GG = _U.helper_18
            TG = _U.helper_10
            IG = {TG(4488)}
            VG = GG(table.unpack(IG))
            IG = _U.helper_18
            BG[1] = _U.helper_10
            BG[2] = {BG[1](4897)}
            UG = IG(table.unpack(BG[2]))
            GG = Color3[UG]
            IG = _U.helper_18
            BG[1] = _U.helper_10
            BG[2] = {BG[1](4947)}
            UG = {IG(table.unpack(BG[2]))}
            TG = GG(table.unpack(UG))
            GG = _U.helper_18
            UG = _U.helper_10
            BG[1] = {UG(4936)}
            IG = GG(table.unpack(BG[1]))
            BG[1] = _U.helper_18
            BG[12] = _U.helper_10
            BG[13] = {BG[12](4586)}
            BG[2] = BG[1](table.unpack(BG[13]))
            GG = Color3[BG[2]]
            BG[1] = _U.helper_18
            BG[12] = _U.helper_10
            BG[13] = {BG[12](4543)}
            BG[2] = {BG[1](table.unpack(BG[13]))}
            UG = GG(table.unpack(BG[2]))
            GG = _U.helper_18
            BG[2] = _U.helper_10
            BG[12] = {BG[2](4686)}
            BG[1] = GG(table.unpack(BG[12]))
            BG[12] = _U.helper_18
            BG[14] = _U.helper_10
            BG[15] = {BG[14](4462)}
            BG[13] = BG[12](table.unpack(BG[15]))
            GG = Color3[BG[13]]
            BG[12] = _U.helper_18
            BG[14] = _U.helper_10
            BG[15] = {BG[14](4833)}
            BG[13] = {BG[12](table.unpack(BG[15]))}
            BG[2] = GG(table.unpack(BG[13]))
            GG = _U.helper_18
            BG[13] = _U.helper_10
            BG[14] = {BG[13](4650)}
            BG[12] = GG(table.unpack(BG[14]))
            BG[14] = _U.helper_18
            BG[16] = _U.helper_10
            BG[17] = {BG[16](4687)}
            BG[15] = BG[14](table.unpack(BG[17]))
            GG = Color3[BG[15]]
            BG[14] = _U.helper_18
            BG[16] = _U.helper_10
            BG[17] = {BG[16](4695)}
            BG[15] = {BG[14](table.unpack(BG[17]))}
            BG[13] = GG(table.unpack(BG[15]))
            GG = _U.helper_18
            BG[15] = _U.helper_10
            BG[16] = {BG[15](4281)}
            BG[14] = GG(table.unpack(BG[16]))
            BG[16] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4375)}
            BG[17] = BG[16](table.unpack(BG[19]))
            GG = Color3[BG[17]]
            BG[16] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4692)}
            BG[17] = {BG[16](table.unpack(BG[19]))}
            BG[15] = GG(table.unpack(BG[17]))
            GG = _U.helper_18
            BG[17] = _U.helper_10
            BG[18] = {BG[17](4628)}
            BG[16] = GG(table.unpack(BG[18]))
            BG[18] = _U.helper_18
            BG[20] = _U.helper_10
            BG[21] = {BG[20](4463)}
            BG[19] = BG[18](table.unpack(BG[21]))
            GG = Color3[BG[19]]
            BG[18] = _U.helper_18
            BG[20] = _U.helper_10
            BG[21] = {BG[20](4624)}
            BG[19] = {BG[18](table.unpack(BG[21]))}
            BG[17] = GG(table.unpack(BG[19]))
            GG = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4835)}
            BG[18] = GG(table.unpack(BG[20]))
            BG[20] = _U.helper_18
            BG[22] = _U.helper_10
            BG[23] = {BG[22](4675)}
            BG[21] = BG[20](table.unpack(BG[23]))
            GG = Color3[BG[21]]
            BG[20] = _U.helper_18
            BG[22] = _U.helper_10
            BG[23] = {BG[22](4717)}
            BG[21] = {BG[20](table.unpack(BG[23]))}
            BG[19] = GG(table.unpack(BG[21]))
            GG = _U.helper_18
            BG[21] = _U.helper_10
            BG[22] = {BG[21](4459)}
            BG[20] = GG(table.unpack(BG[22]))
            BG[22] = _U.helper_18
            BG[24] = _U.helper_10
            BG[25] = {BG[24](4823)}
            BG[23] = BG[22](table.unpack(BG[25]))
            GG = Color3[BG[23]]
            BG[22] = _U.helper_18
            BG[24] = _U.helper_10
            BG[25] = {BG[24](4719)}
            BG[23] = {BG[22](table.unpack(BG[25]))}
            BG[21] = GG(table.unpack(BG[23]))
            GG = _U.helper_18
            BG[23] = _U.helper_10
            BG[24] = {BG[23](4965)}
            BG[22] = GG(table.unpack(BG[24]))
            BG[23] = _U.helper_18
            BG[25] = _U.helper_10
            BG[26] = {BG[25](4404)}
            BG[24] = BG[23](table.unpack(BG[26]))
            BG[26] = _U.helper_18
            BG[28] = _U.helper_10
            BG[29] = {BG[28](4403)}
            BG[27] = BG[26](table.unpack(BG[29]))
            BG[23] = Color3[BG[27]]
            BG[26] = _U.helper_18
            BG[28] = _U.helper_10
            BG[29] = {BG[28](4804)}
            BG[27] = {BG[26](table.unpack(BG[29]))}
            BG[25] = BG[23](table.unpack(BG[27]))
            BG[23] = _U.helper_18
            BG[27] = _U.helper_10
            BG[28] = {BG[27](4298)}
            BG[26] = BG[23](table.unpack(BG[28]))
            EG = {[_G]=JG,[OG]=SG,[RG]=NG,[QG]=FG,[LG]=DG,[YG]=CG,[VG]=TG,[IG]=UG,[BG[1]]=BG[2],[BG[12]]=BG[13],[BG[14]]=BG[15],[BG[16]]=BG[17],[BG[18]]=BG[19],[BG[20]]=BG[21],[BG[22]]=0.96,[BG[24]]=BG[25],[BG[26]]=0.97}
            P = KG.AddTheme
            P = P(KG,EG)
            KG = _U.u_W
            EG = _U.helper_18
            _G = _U.helper_10
            JG = {_G(4797)}
            GG = {EG(table.unpack(JG))}
            P = KG.SetTheme
            P = P(KG,table.unpack(GG))
            EG = _U.helper_18
            _G = _U.helper_10
            JG = {_G(4514)}
            GG = {EG(table.unpack(JG))}
            P = game.GetService
            P = P(game,table.unpack(GG))
            GG = _U.helper_18
            JG = _U.helper_10
            EG = game.GetService
            OG = {JG(4529)}
            _G = {GG(table.unpack(OG))}
            EG = EG(game,table.unpack(_G))
            _G = _U.helper_18
            OG = _U.helper_10
            SG = {OG(4605)}
            JG = {_G(table.unpack(SG))}
            GG = game.GetService
            _G = "game"
            GG = GG(game,table.unpack(JG))
            KG = E[_G]
            _G = "GetService"
            JG = _U.helper_18
            _G = KG[_G]
            SG = _U.helper_10
            RG = {SG(4663)}
            OG = {JG(table.unpack(RG))}
            _G = _G(KG,table.unpack(OG))
            OG = _U.helper_18
            RG = _U.helper_10
            NG = {RG(4303)}
            JG = game.GetService
            SG = {OG(table.unpack(NG))}
            JG = JG(game,table.unpack(SG))
            _U.helper_14 = JG
            SG = _U.helper_18
            NG = _U.helper_10
            OG = game.GetService
            QG = {NG(4321)}
            RG = {SG(table.unpack(QG))}
            OG = OG(game,table.unpack(RG))
            _U.helper_17 = OG
            SG = _U.helper_18
            NG = _U.helper_10
            QG = {NG(4423)}
            RG = SG(table.unpack(QG))
            OG = P[RG]
            _U.u_SG = OG
            _U.u_RG = true
            OG = {}
            _U.u_NG = OG
            LG = G
            OG = function(arg1)
                local N, R
                N = arg1
                R = E.table
                R = R[_U.helper_18(_U.helper_10(4908))](_U.u_NG,N)
                return N
            end
            FG = function(arg1, arg2, arg3)
                local R
                _U.fn_3_cell_N = arg1
                _U.fn_3_cell_F = arg2
                _U.fn_3_cell_L = arg3
                R = _U.u_RG
                if not R then
                    return
                else
                    R = "pcall"
                    R = E[R](function()
            local G, R
            G = _U.u_W
            R = "Notify"
            R = G[R]
            R = R(G,{[_U.helper_18(_U.helper_10(4438))]=_U.fn_3_cell_N,[_U.helper_18(_U.helper_10(4499))]=_U.fn_3_cell_F,[_U.helper_18(_U.helper_10(4399))]=(_U.fn_3_cell_L or 3)})
        end)
                    return
                end
            end
            _U.u_QG = FG
            YG = _U.helper_18
            VG = _U.helper_10
            TG = {VG(4484)}
            CG = {YG(table.unpack(TG))}
            DG = EG.FindFirstChild
            DG = DG(EG,table.unpack(CG))
            FG = DG
            if DG then _s = 355 else _s = 268 end
        elseif _s == 355 then
            G = LG
            DG = G
            LG = FG
            if FG then _s = 531 else _s = 504 end
        elseif _s == 268 then
            FG = EG:WaitForChild(_U.helper_18(_U.helper_10(4957)),10)
            _s = 355
        elseif _s == 531 then
            CG = G
            VG = FG:FindFirstChild(_U.helper_18(_U.helper_10(4892)))
            YG = VG
            if VG then _s = 117 else _s = 176 end
        elseif _s == 504 then
            G = DG
            _U.u_DG = LG
            YG = _U.helper_18
            VG = _U.helper_10
            TG = {VG(4626)}
            CG = YG(table.unpack(TG))
            VG = _U.helper_18
            IG = _U.helper_10
            UG = {IG(4412)}
            TG = VG(table.unpack(UG))
            IG = _U.helper_18
            BG[1] = _U.helper_10
            BG[2] = {BG[1](4952)}
            UG = IG(table.unpack(BG[2]))
            BG[1] = _U.helper_18
            BG[12] = _U.helper_10
            BG[13] = {BG[12](4479)}
            BG[2] = BG[1](table.unpack(BG[13]))
            BG[12] = _U.helper_18
            BG[14] = _U.helper_10
            BG[15] = {BG[14](4433)}
            BG[13] = BG[12](table.unpack(BG[15]))
            BG[14] = _U.helper_18
            BG[16] = _U.helper_10
            BG[17] = {BG[16](4909)}
            BG[15] = BG[14](table.unpack(BG[17]))
            BG[16] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4418)}
            BG[17] = BG[16](table.unpack(BG[19]))
            BG[18] = _U.helper_18
            BG[20] = _U.helper_10
            BG[21] = {BG[20](4783)}
            BG[19] = BG[18](table.unpack(BG[21]))
            BG[20] = _U.helper_18
            BG[22] = _U.helper_10
            BG[23] = {BG[22](4352)}
            BG[21] = BG[20](table.unpack(BG[23]))
            BG[22] = _U.helper_18
            BG[24] = _U.helper_10
            BG[25] = {BG[24](4538)}
            BG[23] = BG[22](table.unpack(BG[25]))
            BG[24] = _U.helper_18
            BG[26] = _U.helper_10
            BG[27] = {BG[26](4828)}
            BG[25] = BG[24](table.unpack(BG[27]))
            BG[26] = _U.helper_18
            BG[28] = _U.helper_10
            BG[29] = {BG[28](4512)}
            BG[27] = BG[26](table.unpack(BG[29]))
            LG = {[CG]=false,[TG]=false,[UG]=false,[BG[2]]=false,[BG[13]]=false,[BG[15]]=32,[BG[17]]=false,[BG[19]]=50,[BG[21]]=false,[BG[23]]=false,[BG[25]]=50,[BG[27]]=true}
            CG = function()
                local uSG
                uSG = _U.u_SG
                return uSG[_U.helper_18(_U.helper_10(4408))]
            end
            _U.u_YG = LG
            VG = function()
                local N, R
                R = _U.u_LG()
                N = R
                R = N
                if N then
                    R = N:FindFirstChild(_U.helper_18(_U.helper_10(4859)))
                end
                return R
            end
            _U.u_LG = CG
            TG = function()
                local N, R
                R = _U.u_LG()
                N = R
                R = N
                if N then
                    R = N:FindFirstChildOfClass(_U.helper_18(_U.helper_10(4357)))
                end
                return R
            end
            _U.u_CG = VG
            _U.u_VG = TG
            IG = _F.fn_32
            _U.u_TG = IG
            UG = function()
                local A, D, F, G, KG, L, N, R, V, W
                R = {}
                N = {}
                F = R
                R = _U.u_TG(_U.u_SG,0,N,F)
                R = _U.u_SG
                L = R[_U.helper_18(_U.helper_10(4677))]
                if L then
                    do local _ = {}end
                    R = _U.u_TG(L,0,N,F)
                    do local _ = {}end
                end
                G = _U.u_SG
                R = "FindFirstChild"
                R = G[R]
                R = R(G,_U.helper_18(_U.helper_10(4867)))
                D = R
                if D then
                    R = _U.u_TG(D,0,N,F)
                end
                R = "pairs"
                V = {}
                W = {E[R](N)}
                KG = W[2]
                R = W[1]
                A = W[3]
                W = R
                while true do
                    A = W(KG,A)
                    if not (A) then break end
                    _G = _U.helper_18(_U.helper_10(4501))
                    table[_G](V,A)
                end
                return V
            end
            _U.u_IG = UG
            UG = _U.u_W
            BG[12] = _U.helper_18
            BG[14] = _U.helper_10
            BG[15] = {BG[14](4832)}
            BG[13] = BG[12](table.unpack(BG[15]))
            BG[12] = _U.helper_18
            BG[15] = _U.helper_10
            BG[16] = {BG[15](4941)}
            BG[14] = BG[12](table.unpack(BG[16]))
            BG[12] = _U.helper_18
            BG[16] = _U.helper_10
            BG[17] = {BG[16](4292)}
            BG[15] = BG[12](table.unpack(BG[17]))
            BG[12] = _U.helper_18
            BG[17] = _U.helper_10
            BG[18] = {BG[17](4864)}
            BG[16] = BG[12](table.unpack(BG[18]))
            BG[12] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4649)}
            BG[17] = BG[12](table.unpack(BG[19]))
            BG[12] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4721)}
            BG[18] = BG[12](table.unpack(BG[20]))
            BG[12] = _U.helper_18
            BG[20] = _U.helper_10
            BG[21] = {BG[20](4648)}
            BG[19] = BG[12](table.unpack(BG[21]))
            BG[12] = _U.helper_18
            BG[21] = _U.helper_10
            BG[22] = {BG[21](4311)}
            BG[20] = BG[12](table.unpack(BG[22]))
            BG[12] = _U.helper_18
            BG[22] = _U.helper_10
            BG[23] = {BG[22](4591)}
            BG[21] = BG[12](table.unpack(BG[23]))
            BG[23] = _U.helper_18
            BG[25] = _U.helper_10
            BG[26] = {BG[25](4893)}
            BG[24] = BG[23](table.unpack(BG[26]))
            BG[12] = UDim2[BG[24]]
            BG[22] = BG[12](620,480)
            BG[12] = _U.helper_18
            BG[24] = _U.helper_10
            BG[25] = {BG[24](4731)}
            BG[23] = BG[12](table.unpack(BG[25]))
            BG[12] = _U.helper_18
            BG[25] = _U.helper_10
            BG[26] = {BG[25](4653)}
            BG[24] = BG[12](table.unpack(BG[26]))
            BG[12] = _U.helper_18
            BG[26] = _U.helper_10
            BG[27] = {BG[26](4413)}
            BG[25] = BG[12](table.unpack(BG[27]))
            BG[26] = _U.helper_18
            BG[28] = _U.helper_10
            BG[29] = {BG[28](4886)}
            BG[27] = BG[26](table.unpack(BG[29]))
            BG[28] = _U.helper_18
            BG[30] = _U.helper_10
            BG[31] = {BG[30](4329)}
            BG[29] = BG[28](table.unpack(BG[31]))
            BG[30] = _U.helper_18
            BG[32] = _U.helper_10
            BG[33] = {BG[32](4969)}
            BG[31] = BG[30](table.unpack(BG[33]))
            BG[32] = _U.helper_18
            BG[34] = _U.helper_10
            BG[35] = {BG[34](4276)}
            BG[33] = BG[32](table.unpack(BG[35]))
            BG[36] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4285)}
            BG[37] = BG[36](table.unpack(BG[39]))
            BG[34] = Enum[BG[37]]
            BG[35] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4487)}
            BG[36] = BG[35](table.unpack(BG[38]))
            BG[32] = BG[34][BG[36]]
            BG[34] = _U.helper_18
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4552)}
            BG[35] = BG[34](table.unpack(BG[37]))
            BG[36] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4622)}
            BG[37] = BG[36](table.unpack(BG[39]))
            BG[34] = {[BG[37]]=false}
            BG[2] = {[BG[13]]=BG[14],[BG[15]]=BG[16],[BG[17]]=BG[18],[BG[19]]=BG[20],[BG[21]]=BG[22],[BG[23]]=BG[24],[BG[25]]=true,[BG[27]]=200,[BG[29]]=false,[BG[31]]=false,[BG[33]]=BG[32],[BG[35]]=BG[34]}
            BG[1] = UG.CreateWindow
            BG[1] = BG[1](UG,BG[2])
            BG[2] = function()
                local F, G, L, N, R, V
                R = _U.u_RG
                G = not R
                if G then
                    return
                else
                    _U.u_RG = G
                    R = _U.u_YG
                    F = _U.helper_18(_U.helper_10(4734))
                    R[F] = false
                    R = _U.u_YG
                    F = _U.helper_18(_U.helper_10(4632))
                    R[F] = false
                    R = _U.u_YG
                    F = _U.helper_18(_U.helper_10(4760))
                    R[F] = false
                    R = _U.u_YG
                    F = _U.helper_18(_U.helper_10(4405))
                    R[F] = false
                    R = _U.u_YG
                    F = _U.helper_18(_U.helper_10(4395))
                    R[F] = false
                    R = _U.u_YG
                    F = _U.helper_18(_U.helper_10(4323))
                    R[F] = false
                    R = _U.u_YG
                    F = _U.helper_18(_U.helper_10(4664))
                    R[F] = false
                    R = _U.u_YG
                    F = _U.helper_18(_U.helper_10(4704))
                    R[F] = false
                    R = E.ipairs
                    V = {R(_U.u_NG)}
                    N = V[1]
                    F = V[2]
                    L = V[3]
                    while true do
                        L,V = N(F,L)
                        if not (L) then break end
                        V = R
                        R = E.pcall
                        R(function()
                local G, R
                G = _U.fn_34_V
                do local _ = {}end
                R = "Disconnect"
                R = G[R]
                R = R(G)
            end)
                    end
                    return
                end
            end
            UG = BG[1].OnDestroy
            UG = UG(BG[1],BG[2])
            BG[2] = _U.helper_18
            BG[13] = _U.helper_10
            BG[14] = {BG[13](4771)}
            BG[12] = BG[2](table.unpack(BG[14]))
            BG[2] = _U.helper_18
            BG[14] = _U.helper_10
            BG[15] = {BG[14](4929)}
            UG = BG[1].CreateTopbarButton
            BG[13] = BG[2](table.unpack(BG[15]))
            BG[2] = function()
                local G, R
                R = "setclipboard"
                if E[R] then
                    R = "setclipboard"
                    R = E[R](_U.helper_18(_U.helper_10(4406)))
                end
                G = _U.u_W
                R = "Notify"
                R = G[R]
                R = R(G,{[_U.helper_18(_U.helper_10(4894))]=_U.helper_18(_U.helper_10(4308)),[_U.helper_18(_U.helper_10(4733))]=_U.helper_18(_U.helper_10(4439)),[_U.helper_18(_U.helper_10(4922))]=3})
            end
            UG = UG(BG[1],BG[12],BG[13],BG[2],50)
            BG[12] = _U.helper_18
            BG[14] = _U.helper_10
            BG[15] = {BG[14](4809)}
            BG[13] = BG[12](table.unpack(BG[15]))
            BG[12] = _U.helper_18
            BG[15] = _U.helper_10
            BG[16] = {BG[15](4736)}
            BG[14] = BG[12](table.unpack(BG[16]))
            BG[12] = _U.helper_18
            BG[16] = _U.helper_10
            BG[17] = {BG[16](4525)}
            BG[15] = BG[12](table.unpack(BG[17]))
            BG[17] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4654)}
            BG[18] = BG[17](table.unpack(BG[20]))
            BG[12] = Color3[BG[18]]
            BG[17] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4636)}
            BG[18] = {BG[17](table.unpack(BG[20]))}
            BG[16] = BG[12](table.unpack(BG[18]))
            BG[2] = {[BG[13]]=BG[14],[BG[15]]=BG[16]}
            UG = BG[1].Tag
            UG = UG(BG[1],BG[2])
            UG = _U.u_W
            BG[13] = _U.helper_18
            BG[15] = _U.helper_10
            BG[16] = {BG[15](4964)}
            BG[14] = BG[13](table.unpack(BG[16]))
            BG[13] = _U.helper_18
            BG[16] = _U.helper_10
            BG[17] = {BG[16](4685)}
            BG[15] = BG[13](table.unpack(BG[17]))
            BG[13] = _U.helper_18
            BG[17] = _U.helper_10
            BG[18] = {BG[17](4326)}
            BG[16] = BG[13](table.unpack(BG[18]))
            BG[13] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4528)}
            BG[17] = BG[13](table.unpack(BG[19]))
            BG[13] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4888)}
            BG[18] = BG[13](table.unpack(BG[20]))
            BG[2] = UG.CreateFolder
            BG[12] = {[BG[14]]=BG[15],[BG[16]]=BG[17],[BG[18]]=true}
            BG[2] = BG[2](UG,BG[1],BG[12])
            UG = _U.u_W
            BG[14] = _U.helper_18
            BG[16] = _U.helper_10
            BG[17] = {BG[16](4799)}
            BG[15] = BG[14](table.unpack(BG[17]))
            BG[14] = _U.helper_18
            BG[17] = _U.helper_10
            BG[18] = {BG[17](4279)}
            BG[16] = BG[14](table.unpack(BG[18]))
            BG[14] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4457)}
            BG[17] = BG[14](table.unpack(BG[19]))
            BG[14] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4397)}
            BG[12] = UG.CreateFolder
            BG[18] = BG[14](table.unpack(BG[20]))
            BG[13] = {[BG[15]]=BG[16],[BG[17]]=BG[18]}
            BG[12] = BG[12](UG,BG[1],BG[13])
            BG[14] = _U.helper_18
            BG[16] = _U.helper_10
            BG[17] = {BG[16](4790)}
            BG[15] = BG[14](table.unpack(BG[17]))
            BG[14] = _U.helper_18
            BG[17] = _U.helper_10
            BG[18] = {BG[17](4583)}
            BG[16] = BG[14](table.unpack(BG[18]))
            BG[14] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4469)}
            BG[17] = BG[14](table.unpack(BG[19]))
            BG[14] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4913)}
            BG[18] = BG[14](table.unpack(BG[20]))
            BG[13] = {[BG[15]]=BG[16],[BG[17]]=BG[18]}
            UG = BG[2].Tab
            UG = UG(BG[2],BG[13])
            BG[15] = _U.helper_18
            BG[17] = _U.helper_10
            BG[18] = {BG[17](4896)}
            BG[16] = BG[15](table.unpack(BG[18]))
            BG[15] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4825)}
            BG[17] = BG[15](table.unpack(BG[19]))
            BG[15] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4694)}
            BG[18] = BG[15](table.unpack(BG[20]))
            BG[15] = _U.helper_18
            BG[20] = _U.helper_10
            BG[21] = {BG[20](4545)}
            BG[19] = BG[15](table.unpack(BG[21]))
            BG[14] = {[BG[16]]=BG[17],[BG[18]]=BG[19]}
            BG[13] = BG[2].Tab
            BG[13] = BG[13](BG[2],BG[14])
            BG[16] = _U.helper_18
            BG[18] = _U.helper_10
            BG[19] = {BG[18](4713)}
            BG[17] = BG[16](table.unpack(BG[19]))
            BG[16] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4491)}
            BG[18] = BG[16](table.unpack(BG[20]))
            BG[16] = _U.helper_18
            BG[20] = _U.helper_10
            BG[21] = {BG[20](4882)}
            BG[19] = BG[16](table.unpack(BG[21]))
            BG[16] = _U.helper_18
            BG[21] = _U.helper_10
            BG[22] = {BG[21](4519)}
            BG[20] = BG[16](table.unpack(BG[22]))
            BG[15] = {[BG[17]]=BG[18],[BG[19]]=BG[20]}
            BG[14] = BG[12].Tab
            BG[14] = BG[14](BG[12],BG[15])
            BG[17] = _U.helper_18
            BG[19] = _U.helper_10
            BG[20] = {BG[19](4280)}
            BG[18] = BG[17](table.unpack(BG[20]))
            BG[17] = _U.helper_18
            BG[20] = _U.helper_10
            BG[21] = {BG[20](4924)}
            BG[19] = BG[17](table.unpack(BG[21]))
            BG[17] = _U.helper_18
            BG[21] = _U.helper_10
            BG[22] = {BG[21](4763)}
            BG[20] = BG[17](table.unpack(BG[22]))
            BG[17] = _U.helper_18
            BG[22] = _U.helper_10
            BG[23] = {BG[22](4688)}
            BG[15] = BG[12].Tab
            BG[21] = BG[17](table.unpack(BG[23]))
            BG[16] = {[BG[18]]=BG[19],[BG[20]]=BG[21]}
            BG[15] = BG[15](BG[12],BG[16])
            BG[18] = _U.helper_18
            BG[20] = _U.helper_10
            BG[21] = {BG[20](4661)}
            BG[19] = BG[18](table.unpack(BG[21]))
            BG[18] = _U.helper_18
            BG[21] = _U.helper_10
            BG[22] = {BG[21](4486)}
            BG[20] = BG[18](table.unpack(BG[22]))
            BG[18] = _U.helper_18
            BG[22] = _U.helper_10
            BG[23] = {BG[22](4920)}
            BG[21] = BG[18](table.unpack(BG[23]))
            BG[18] = _U.helper_18
            BG[23] = _U.helper_10
            BG[24] = {BG[23](4730)}
            BG[16] = BG[12].Tab
            BG[22] = BG[18](table.unpack(BG[24]))
            BG[17] = {[BG[19]]=BG[20],[BG[21]]=BG[22]}
            BG[16] = BG[16](BG[12],BG[17])
            BG[19] = function(arg1, arg2)
                local L, R
                _U.fn_36_cell_N = arg1
                _U.fn_36_cell_F = arg2
                L = not _U.fn_36_cell_N
                R = L
                if not (L) then
                    R = _U.u_BG18
                end
                if R then
                    return
                else
                    _U.u_BG18 = true
                    R = E.pcall
                    R(function()
            local G, R
            G = _U.fn_36_cell_N
            R = "Set"
            do local _ = {}end
            R = G[R]
            R = R(G,_U.fn_36_cell_F)
            do local _ = {}end
        end)
                    R = false
                    _U.u_BG18 = R
                    return
                end
            end
            _U.u_BG18 = false
            _U.u_BG17 = BG[19]
            _U.u_BG23 = nil
            _U.u_BG19 = nil
            _U.u_BG20 = nil
            BG[30] = _U.helper_18
            BG[32] = _U.helper_10
            BG[33] = {BG[32](4389)}
            BG[31] = BG[30](table.unpack(BG[33]))
            BG[30] = _U.helper_18
            BG[33] = _U.helper_10
            BG[34] = {BG[33](4336)}
            BG[32] = BG[30](table.unpack(BG[34]))
            BG[30] = _U.helper_18
            BG[34] = _U.helper_10
            BG[35] = {BG[34](4729)}
            BG[33] = BG[30](table.unpack(BG[35]))
            BG[30] = _U.helper_18
            BG[35] = _U.helper_10
            BG[36] = {BG[35](4680)}
            BG[28] = UG.Paragraph
            BG[34] = BG[30](table.unpack(BG[36]))
            BG[29] = {[BG[31]]=BG[32],[BG[33]]=BG[34]}
            BG[28] = BG[28](UG,BG[29])
            BG[28] = UG.Divider
            BG[28] = BG[28](UG)
            BG[30] = _U.helper_18
            BG[32] = _U.helper_10
            BG[33] = {BG[32](4355)}
            BG[31] = BG[30](table.unpack(BG[33]))
            BG[30] = _U.helper_18
            BG[33] = _U.helper_10
            BG[34] = {BG[33](4551)}
            BG[32] = BG[30](table.unpack(BG[34]))
            BG[30] = _U.helper_18
            BG[34] = _U.helper_10
            BG[35] = {BG[34](4384)}
            BG[33] = BG[30](table.unpack(BG[35]))
            BG[30] = _U.helper_18
            BG[35] = _U.helper_10
            BG[36] = {BG[35](4820)}
            BG[34] = BG[30](table.unpack(BG[36]))
            BG[30] = _U.helper_18
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4849)}
            BG[35] = BG[30](table.unpack(BG[37]))
            BG[36] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4582)}
            BG[37] = BG[36](table.unpack(BG[39]))
            BG[36] = function(arg1)
                local F, N, R
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    R = N
                    if N then
                        R = not _U.u_DG
                    end
                    if R then
                        R = _U.u_QG(_U.helper_18(_U.helper_10(4602)),_U.helper_18(_U.helper_10(4854)),5)
                        R = _U.u_BG17(_U.u_BG23,false)
                        return
                    else
                        R = _U.helper_18
                        F = R(_U.helper_10(4576))
                        R = N
                        _U.u_YG[F] = R
                        return
                    end
                end
            end
            BG[29] = {[BG[31]]=BG[32],[BG[33]]=BG[34],[BG[35]]=false,[BG[37]]=BG[36]}
            BG[28] = UG.Toggle
            BG[28] = BG[28](UG,BG[29])
            _U.u_BG23 = BG[28]
            BG[31] = _U.helper_18
            BG[33] = _U.helper_10
            BG[34] = {BG[33](4464)}
            BG[32] = BG[31](table.unpack(BG[34]))
            BG[31] = _U.helper_18
            BG[34] = _U.helper_10
            BG[35] = {BG[34](4963)}
            BG[33] = BG[31](table.unpack(BG[35]))
            BG[31] = _U.helper_18
            BG[35] = _U.helper_10
            BG[36] = {BG[35](4714)}
            BG[34] = BG[31](table.unpack(BG[36]))
            BG[31] = _U.helper_18
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4928)}
            BG[35] = BG[31](table.unpack(BG[37]))
            BG[31] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4481)}
            BG[36] = BG[31](table.unpack(BG[38]))
            BG[31] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4638)}
            BG[37] = BG[31](table.unpack(BG[39]))
            BG[31] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4312)}
            BG[38] = BG[31](table.unpack(BG[40]))
            BG[31] = function()
                local R
                R = _U.u_DG
                if not R then
                    R = _U.u_QG(_U.helper_18(_U.helper_10(4844)),_U.helper_18(_U.helper_10(4398)),4)
                    return
                else
                    R = _U.u_IG()
                    _U.fn_38_cell_N = R
                    R = E.task
                    R = R[_U.helper_18(_U.helper_10(4490))](function()
            local D, F, G, KG, L, N, R, V
            R = #_U.fn_38_cell_N
            if R>0 then
                R = "pcall"
                R = E[R](function()
            local G, R
            G = _U.u_DG
            R = "FireServer"
            R = G[R]
            R = R(G,_U.helper_18(_U.helper_10(4299)),{[_U.helper_18(_U.helper_10(4392))]=_U.fn_38_cell_N,[_U.helper_18(_U.helper_10(4945))]={}})
        end)
                if R then
                    L = _U.helper_18(_U.helper_10(4274))
                    V = _U.helper_18(_U.helper_10(4580))
                    _U.helper_18(_U.helper_10(4919))
                    R = _U.u_QG(L,(V..D),4)
                else
                    R = _U.u_QG(_U.helper_18(_U.helper_10(4937)),_U.helper_18(_U.helper_10(4815)),4)
                end
            else
                R = "pcall"
                R = E[R](function()
            local G, R
            G = _U.u_DG
            R = "FireServer"
            R = G[R]
            R = R(G,_U.helper_18(_U.helper_10(4716)),{[_U.helper_18(_U.helper_10(4697))]={},[_U.helper_18(_U.helper_10(4723))]={}})
        end)
                N = R
                G = _U.u_QG
                L = _U.helper_18(_U.helper_10(4623))
                KG = G
                V = N
                D = G
                if N then
                    V = _U.helper_18(_U.helper_10(4911))
                end
                F = V
                if not (V) then
                    F = _U.helper_18(_U.helper_10(4574))
                end
                R = D(L,F,4)
            end
        end)
                    return
                end
            end
            BG[30] = {[BG[32]]=BG[33],[BG[34]]=BG[35],[BG[36]]=BG[37],[BG[38]]=BG[31]}
            BG[29] = UG.Button
            BG[29] = BG[29](UG,BG[30])
            BG[31] = _U.helper_18
            BG[33] = _U.helper_10
            BG[34] = {BG[33](4607)}
            BG[32] = BG[31](table.unpack(BG[34]))
            BG[31] = _U.helper_18
            BG[34] = _U.helper_10
            BG[35] = {BG[34](4410)}
            BG[33] = BG[31](table.unpack(BG[35]))
            BG[31] = _U.helper_18
            BG[35] = _U.helper_10
            BG[36] = {BG[35](4302)}
            BG[34] = BG[31](table.unpack(BG[36]))
            BG[31] = _U.helper_18
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4506)}
            BG[35] = BG[31](table.unpack(BG[37]))
            BG[30] = {[BG[32]]=BG[33],[BG[34]]=BG[35]}
            BG[29] = BG[13].Paragraph
            BG[29] = BG[29](BG[13],BG[30])
            BG[29] = BG[13].Divider
            BG[29] = BG[29](BG[13])
            BG[31] = _U.helper_18
            BG[33] = _U.helper_10
            BG[34] = {BG[33](4637)}
            BG[32] = BG[31](table.unpack(BG[34]))
            BG[31] = _U.helper_18
            BG[34] = _U.helper_10
            BG[35] = {BG[34](4851)}
            BG[33] = BG[31](table.unpack(BG[35]))
            BG[31] = _U.helper_18
            BG[35] = _U.helper_10
            BG[36] = {BG[35](4890)}
            BG[34] = BG[31](table.unpack(BG[36]))
            BG[31] = _U.helper_18
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4445)}
            BG[35] = BG[31](table.unpack(BG[37]))
            BG[31] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4526)}
            BG[36] = BG[31](table.unpack(BG[38]))
            BG[37] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4328)}
            BG[38] = BG[37](table.unpack(BG[40]))
            BG[37] = function(arg1)
                local F, N, R
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    R = N
                    do local _ = {}end
                    if N then
                        R = not _U.u_DG
                    end
                    if R then
                        R = _U.u_QG(_U.helper_18(_U.helper_10(4839)),_U.helper_18(_U.helper_10(4927)),4)
                        R = _U.u_BG17(_U.u_BG19,false)
                        return
                    else
                        R = _U.helper_18
                        F = R(_U.helper_10(4347))
                        R = N
                        _U.u_YG[F] = R
                        return
                    end
                end
            end
            BG[30] = {[BG[32]]=BG[33],[BG[34]]=BG[35],[BG[36]]=false,[BG[38]]=BG[37]}
            BG[29] = BG[13].Toggle
            BG[29] = BG[29](BG[13],BG[30])
            _U.u_BG19 = BG[29]
            BG[32] = _U.helper_18
            BG[34] = _U.helper_10
            BG[35] = {BG[34](4874)}
            BG[33] = BG[32](table.unpack(BG[35]))
            BG[32] = _U.helper_18
            BG[35] = _U.helper_10
            BG[36] = {BG[35](4555)}
            BG[34] = BG[32](table.unpack(BG[36]))
            BG[32] = _U.helper_18
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4759)}
            BG[35] = BG[32](table.unpack(BG[37]))
            BG[32] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4673)}
            BG[36] = BG[32](table.unpack(BG[38]))
            BG[32] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4641)}
            BG[37] = BG[32](table.unpack(BG[39]))
            BG[38] = _U.helper_18
            BG[40] = _U.helper_10
            BG[41] = {BG[40](4401)}
            BG[39] = BG[38](table.unpack(BG[41]))
            BG[38] = function(arg1)
                local F, N, R
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    R = N
                    if N then
                        R = not _U.u_DG
                    end
                    if R then
                        R = _U.u_QG(_U.helper_18(_U.helper_10(4872)),_U.helper_18(_U.helper_10(4314)),4)
                        R = _U.u_BG17(_U.u_BG20,false)
                        return
                    else
                        R = _U.helper_18
                        F = R(_U.helper_10(4708))
                        R = N
                        _U.u_YG[F] = R
                        return
                    end
                end
            end
            BG[31] = {[BG[33]]=BG[34],[BG[35]]=BG[36],[BG[37]]=false,[BG[39]]=BG[38]}
            BG[30] = BG[13].Toggle
            BG[30] = BG[30](BG[13],BG[31])
            _U.u_BG20 = BG[30]
            BG[33] = _U.helper_18
            BG[35] = _U.helper_10
            BG[36] = {BG[35](4796)}
            BG[34] = BG[33](table.unpack(BG[36]))
            BG[33] = _U.helper_18
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4659)}
            BG[35] = BG[33](table.unpack(BG[37]))
            BG[33] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4578)}
            BG[36] = BG[33](table.unpack(BG[38]))
            BG[33] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4762)}
            BG[37] = BG[33](table.unpack(BG[39]))
            BG[33] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4942)}
            BG[38] = BG[33](table.unpack(BG[40]))
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4814)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = function(arg1)
                local F, N, R
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    R = _U.helper_18
                    F = R(_U.helper_10(4478))
                    R = N
                    _U.u_YG[F] = R
                    return
                end
            end
            BG[32] = {[BG[34]]=BG[35],[BG[36]]=BG[37],[BG[38]]=false,[BG[40]]=BG[39]}
            BG[31] = BG[13].Toggle
            BG[31] = BG[31](BG[13],BG[32])
            BG[34] = _U.helper_18
            BG[22] = BG[31]
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4741)}
            BG[35] = BG[34](table.unpack(BG[37]))
            BG[34] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4468)}
            BG[36] = BG[34](table.unpack(BG[38]))
            BG[34] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4447)}
            BG[37] = BG[34](table.unpack(BG[39]))
            BG[34] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4778)}
            BG[38] = BG[34](table.unpack(BG[40]))
            BG[32] = BG[14].Paragraph
            BG[33] = {[BG[35]]=BG[36],[BG[37]]=BG[38]}
            BG[32] = BG[32](BG[14],BG[33])
            BG[32] = BG[14].Divider
            BG[32] = BG[32](BG[14])
            BG[34] = _U.helper_18
            BG[36] = _U.helper_10
            BG[37] = {BG[36](4954)}
            BG[35] = BG[34](table.unpack(BG[37]))
            BG[34] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4847)}
            BG[36] = BG[34](table.unpack(BG[38]))
            BG[34] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4640)}
            BG[37] = BG[34](table.unpack(BG[39]))
            BG[34] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4544)}
            BG[38] = BG[34](table.unpack(BG[40]))
            BG[34] = _U.helper_18
            BG[40] = _U.helper_10
            BG[41] = {BG[40](4332)}
            BG[39] = BG[34](table.unpack(BG[41]))
            BG[40] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4944)}
            BG[32] = BG[14].Toggle
            BG[41] = BG[40](table.unpack(BG[43]))
            BG[40] = function(arg1)
                local D, F, G, N, R, V
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    R = _U.helper_18
                    do local _ = {}end
                    F = R(_U.helper_10(4353))
                    R = N
                    _U.u_YG[F] = R
                    R = _U.u_VG()
                    F = R
                    if F then
                        G = _U.helper_18
                        V = G
                        R = G(_U.helper_10(4453))
                        D = N
                        if N then
                            _G = 4595
                            D = _U.u_YG[_U.helper_18(_U.helper_10(_G))]
                        end
                        F[R] = (D or 16)
                    end
                    do local _ = {}end
                    return
                end
            end
            BG[33] = {[BG[35]]=BG[36],[BG[37]]=BG[38],[BG[39]]=false,[BG[41]]=BG[40]}
            BG[32] = BG[32](BG[14],BG[33])
            BG[25] = BG[32]
            BG[35] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4500)}
            BG[36] = BG[35](table.unpack(BG[38]))
            BG[35] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4856)}
            BG[37] = BG[35](table.unpack(BG[39]))
            BG[35] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4589)}
            BG[38] = BG[35](table.unpack(BG[40]))
            BG[35] = _U.helper_18
            BG[40] = _U.helper_10
            BG[41] = {BG[40](4523)}
            BG[39] = BG[35](table.unpack(BG[41]))
            BG[35] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4715)}
            BG[40] = BG[35](table.unpack(BG[42]))
            BG[41] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4870)}
            BG[42] = BG[41](table.unpack(BG[44]))
            BG[43] = _U.helper_18
            BG[45] = _U.helper_10
            BG[46] = {BG[45](4822)}
            BG[44] = BG[43](table.unpack(BG[46]))
            BG[45] = _U.helper_18
            BG[47] = _U.helper_10
            BG[48] = {BG[47](4830)}
            BG[46] = BG[45](table.unpack(BG[48]))
            BG[47] = _U.helper_18
            BG[49] = _U.helper_10
            BG[50] = {BG[49](4502)}
            BG[48] = BG[47](table.unpack(BG[50]))
            BG[41] = {[BG[44]]=16,[BG[46]]=200,[BG[48]]=32}
            BG[43] = _U.helper_18
            BG[45] = _U.helper_10
            BG[46] = {BG[45](4943)}
            BG[44] = BG[43](table.unpack(BG[46]))
            BG[33] = BG[14].Slider
            BG[43] = function(arg1)
                local F, G, L, N, R
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    G = _U.u_YG
                    R = _U.helper_18
                    F = R(_U.helper_10(4494))
                    R = tonumber(N) or 32
                    G[F] = R
                    R = _U.u_YG[_U.helper_18(_U.helper_10(4803))]
                    if R then
                        R = _U.u_VG
                        F = R()
                        if F then
                            R = _U.helper_18
                            L = R(_U.helper_10(4824))
                            R = _U.u_YG[_U.helper_18(_U.helper_10(4827))]
                            F[L] = R
                        end
                    end
                    return
                end
            end
            BG[34] = {[BG[36]]=BG[37],[BG[38]]=BG[39],[BG[40]]=1,[BG[42]]=BG[41],[BG[44]]=BG[43]}
            BG[33] = BG[33](BG[14],BG[34])
            BG[35] = _U.helper_18
            BG[37] = _U.helper_10
            BG[38] = {BG[37](4744)}
            BG[36] = BG[35](table.unpack(BG[38]))
            BG[35] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4588)}
            BG[37] = BG[35](table.unpack(BG[39]))
            BG[35] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4712)}
            BG[38] = BG[35](table.unpack(BG[40]))
            BG[35] = _U.helper_18
            BG[40] = _U.helper_10
            BG[41] = {BG[40](4629)}
            BG[39] = BG[35](table.unpack(BG[41]))
            BG[35] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4885)}
            BG[40] = BG[35](table.unpack(BG[42]))
            BG[41] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4442)}
            BG[42] = BG[41](table.unpack(BG[44]))
            BG[41] = function(arg1)
                local D, F, G, N, R, V
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    do local _ = {}end
                    R = _U.helper_18
                    do local _ = {}end
                    do local _ = {}end
                    F = R(_U.helper_10(4735))
                    R = N
                    do local _ = {}end
                    _U.u_YG[F] = R
                    do local _ = {}end
                    R = _U.u_VG()
                    do local _ = {}end
                    F = R
                    if F then
                        R = _U.helper_18(_U.helper_10(4801))
                        F[R] = true
                        G = _U.helper_18
                        R = G(_U.helper_10(4681))
                        V = G
                        D = N
                        if N then
                            _G = 4728
                            D = _U.u_YG[_U.helper_18(_U.helper_10(_G))]
                        end
                        do local _ = {}end
                        F[R] = (D or 50)
                    end
                    return
                end
            end
            BG[33] = BG[14].Toggle
            BG[34] = {[BG[36]]=BG[37],[BG[38]]=BG[39],[BG[40]]=false,[BG[42]]=BG[41]}
            BG[33] = BG[33](BG[14],BG[34])
            BG[26] = BG[33]
            BG[36] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4340)}
            BG[37] = BG[36](table.unpack(BG[39]))
            BG[36] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4917)}
            BG[38] = BG[36](table.unpack(BG[40]))
            BG[36] = _U.helper_18
            BG[40] = _U.helper_10
            BG[41] = {BG[40](4505)}
            BG[39] = BG[36](table.unpack(BG[41]))
            BG[36] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4656)}
            BG[40] = BG[36](table.unpack(BG[42]))
            BG[36] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4865)}
            BG[41] = BG[36](table.unpack(BG[43]))
            BG[42] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4497)}
            BG[43] = BG[42](table.unpack(BG[45]))
            BG[44] = _U.helper_18
            BG[46] = _U.helper_10
            BG[47] = {BG[46](4746)}
            BG[45] = BG[44](table.unpack(BG[47]))
            BG[46] = _U.helper_18
            BG[48] = _U.helper_10
            BG[49] = {BG[48](4363)}
            BG[47] = BG[46](table.unpack(BG[49]))
            BG[48] = _U.helper_18
            BG[50] = _U.helper_10
            BG[51] = {BG[50](4667)}
            BG[49] = BG[48](table.unpack(BG[51]))
            BG[42] = {[BG[45]]=50,[BG[47]]=300,[BG[49]]=50}
            BG[44] = _U.helper_18
            BG[46] = _U.helper_10
            BG[47] = {BG[46](4452)}
            BG[34] = BG[14].Slider
            BG[45] = BG[44](table.unpack(BG[47]))
            BG[44] = function(arg1)
                local F, G, L, N, R
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    G = _U.u_YG
                    R = _U.helper_18
                    F = R(_U.helper_10(4612))
                    R = tonumber(N) or 50
                    G[F] = R
                    R = _U.u_YG[_U.helper_18(_U.helper_10(4955))]
                    if R then
                        R = _U.u_VG
                        F = R()
                        if F then
                            R = _U.helper_18
                            L = R(_U.helper_10(4601))
                            R = true
                            F[L] = R
                            R = _U.helper_18
                            L = R(_U.helper_10(4808))
                            R = _U.u_YG[_U.helper_18(_U.helper_10(4934))]
                            F[L] = R
                        end
                    end
                    return
                end
            end
            BG[35] = {[BG[37]]=BG[38],[BG[39]]=BG[40],[BG[41]]=1,[BG[43]]=BG[42],[BG[45]]=BG[44]}
            BG[34] = BG[34](BG[14],BG[35])
            BG[36] = _U.helper_18
            BG[38] = _U.helper_10
            BG[39] = {BG[38](4901)}
            BG[37] = BG[36](table.unpack(BG[39]))
            BG[36] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4880)}
            BG[38] = BG[36](table.unpack(BG[40]))
            BG[36] = _U.helper_18
            BG[40] = _U.helper_10
            BG[41] = {BG[40](4524)}
            BG[39] = BG[36](table.unpack(BG[41]))
            BG[36] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4599)}
            BG[40] = BG[36](table.unpack(BG[42]))
            BG[36] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4753)}
            BG[41] = BG[36](table.unpack(BG[43]))
            BG[42] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4705)}
            BG[43] = BG[42](table.unpack(BG[45]))
            BG[42] = function(arg1)
                local F, N, R
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    R = _U.helper_18
                    F = R(_U.helper_10(4411))
                    R = N
                    _U.u_YG[F] = R
                    return
                end
            end
            BG[35] = {[BG[37]]=BG[38],[BG[39]]=BG[40],[BG[41]]=false,[BG[43]]=BG[42]}
            BG[34] = BG[14].Toggle
            BG[34] = BG[34](BG[14],BG[35])
            BG[21] = BG[34]
            BG[37] = _U.helper_18
            BG[39] = _U.helper_10
            BG[40] = {BG[39](4676)}
            BG[38] = BG[37](table.unpack(BG[40]))
            BG[37] = _U.helper_18
            BG[40] = _U.helper_10
            BG[41] = {BG[40](4767)}
            BG[39] = BG[37](table.unpack(BG[41]))
            BG[37] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4456)}
            BG[40] = BG[37](table.unpack(BG[42]))
            BG[37] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4546)}
            BG[41] = BG[37](table.unpack(BG[43]))
            BG[37] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4720)}
            BG[42] = BG[37](table.unpack(BG[44]))
            BG[43] = _U.helper_18
            BG[45] = _U.helper_10
            BG[46] = {BG[45](4806)}
            BG[44] = BG[43](table.unpack(BG[46]))
            BG[43] = function(arg1)
                local D, F, KG, L, N, R, V, W
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    R = _U.helper_18
                    F = R(_U.helper_10(4931))
                    R = N
                    _U.u_YG[F] = R
                    if not N then
                        R = _U.u_CG()
                        F = R
                        if F then
                            R = "ipairs"
                            KG = {E[R](F:GetChildren())}
                            L = KG[2]
                            R = KG[1]
                            V = R
                            D = KG[3]
                            while true do
                                D,A = V(L,D)
                                if not (D) then break end
                                _G = {_U.helper_10(4802)}
                                W = A[_U.helper_18(table.unpack(_G))]
                                _G = {_U.helper_10(4967)}
                                if W==_U.helper_18(table.unpack(_G)) then
                                    A:Destroy()
                                end
                            end
                        end
                    end
                    return
                end
            end
            BG[35] = BG[14].Toggle
            BG[36] = {[BG[38]]=BG[39],[BG[40]]=BG[41],[BG[42]]=false,[BG[44]]=BG[43]}
            BG[35] = BG[35](BG[14],BG[36])
            BG[24] = BG[35]
            BG[38] = _U.helper_18
            BG[40] = _U.helper_10
            BG[41] = {BG[40](4520)}
            BG[39] = BG[38](table.unpack(BG[41]))
            BG[38] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4316)}
            BG[40] = BG[38](table.unpack(BG[42]))
            BG[38] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4592)}
            BG[41] = BG[38](table.unpack(BG[43]))
            BG[38] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4420)}
            BG[42] = BG[38](table.unpack(BG[44]))
            BG[38] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4584)}
            BG[43] = BG[38](table.unpack(BG[45]))
            BG[44] = _U.helper_18
            BG[46] = _U.helper_10
            BG[47] = {BG[46](4598)}
            BG[45] = BG[44](table.unpack(BG[47]))
            BG[46] = _U.helper_18
            BG[48] = _U.helper_10
            BG[49] = {BG[48](4674)}
            BG[47] = BG[46](table.unpack(BG[49]))
            BG[48] = _U.helper_18
            BG[50] = _U.helper_10
            BG[51] = {BG[50](4318)}
            BG[49] = BG[48](table.unpack(BG[51]))
            BG[50] = _U.helper_18
            BG[52] = _U.helper_10
            BG[53] = {BG[52](4369)}
            BG[51] = BG[50](table.unpack(BG[53]))
            BG[44] = {[BG[47]]=10,[BG[49]]=300,[BG[51]]=50}
            BG[46] = _U.helper_18
            BG[48] = _U.helper_10
            BG[49] = {BG[48](4836)}
            BG[47] = BG[46](table.unpack(BG[49]))
            BG[46] = function(arg1)
                local F, G, N, R
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    G = _U.u_YG
                    R = _U.helper_18
                    F = R(_U.helper_10(4789))
                    R = tonumber(N) or 50
                    G[F] = R
                    return
                end
            end
            BG[37] = {[BG[39]]=BG[40],[BG[41]]=BG[42],[BG[43]]=1,[BG[45]]=BG[44],[BG[47]]=BG[46]}
            BG[36] = BG[14].Slider
            BG[36] = BG[36](BG[14],BG[37])
            BG[39] = _U.helper_18
            BG[27] = BG[36]
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4813)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4925)}
            BG[41] = BG[39](table.unpack(BG[43]))
            BG[39] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4417)}
            BG[42] = BG[39](table.unpack(BG[44]))
            BG[39] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4770)}
            BG[43] = BG[39](table.unpack(BG[45]))
            BG[38] = {[BG[40]]=BG[41],[BG[42]]=BG[43]}
            BG[37] = BG[15].Paragraph
            BG[37] = BG[37](BG[15],BG[38])
            BG[37] = BG[15].Divider
            BG[37] = BG[37](BG[15])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4749)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4564)}
            BG[41] = BG[39](table.unpack(BG[43]))
            BG[39] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4521)}
            BG[42] = BG[39](table.unpack(BG[44]))
            BG[39] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4471)}
            BG[43] = BG[39](table.unpack(BG[45]))
            BG[39] = _U.helper_18
            BG[45] = _U.helper_10
            BG[46] = {BG[45](4617)}
            BG[44] = BG[39](table.unpack(BG[46]))
            BG[45] = _U.helper_18
            BG[47] = _U.helper_10
            BG[48] = {BG[47](4866)}
            BG[46] = BG[45](table.unpack(BG[48]))
            BG[37] = BG[15].Toggle
            BG[45] = function(arg1)
                local F, N, R
                do local _ = {}end
                N = arg1
                if _U.u_BG18 then
                    return
                else
                    R = _U.helper_18
                    F = R(_U.helper_10(4503))
                    R = N
                    _U.u_YG[F] = R
                    return
                end
            end
            BG[38] = {[BG[40]]=BG[41],[BG[42]]=BG[43],[BG[44]]=true,[BG[46]]=BG[45]}
            BG[37] = BG[37](BG[15],BG[38])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4860)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4476)}
            BG[41] = BG[39](table.unpack(BG[43]))
            BG[39] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4337)}
            BG[42] = BG[39](table.unpack(BG[44]))
            BG[39] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4737)}
            BG[43] = BG[39](table.unpack(BG[45]))
            BG[39] = _U.helper_18
            BG[45] = _U.helper_10
            BG[46] = {BG[45](4831)}
            BG[44] = BG[39](table.unpack(BG[46]))
            BG[39] = _U.helper_18
            BG[46] = _U.helper_10
            BG[47] = {BG[46](4855)}
            BG[45] = BG[39](table.unpack(BG[47]))
            BG[39] = _U.helper_18
            BG[47] = _U.helper_10
            BG[48] = {BG[47](4689)}
            BG[46] = BG[39](table.unpack(BG[48]))
            BG[39] = function()
                local R
                R = _U.u_QG(_U.helper_18(_U.helper_10(4293)),_U.helper_18(_U.helper_10(4306)),2)
                R = E.task
                R = R[_U.helper_18(_U.helper_10(4914))](0.5,function()
        local R
        R = "pcall"
        R = E[R](function()
        local G, R
        G = _U.helper_14
        R = "TeleportToPlaceInstance"
        R = G[R]
        R = R(G,game[_U.helper_18(_U.helper_10(4926))],game[_U.helper_18(_U.helper_10(4709))],_U.u_SG)
    end)
    end)
            end
            BG[38] = {[BG[40]]=BG[41],[BG[42]]=BG[43],[BG[44]]=BG[45],[BG[46]]=BG[39]}
            BG[37] = BG[15].Button
            BG[37] = BG[37](BG[15],BG[38])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4791)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4873)}
            BG[41] = BG[39](table.unpack(BG[43]))
            BG[39] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4275)}
            BG[42] = BG[39](table.unpack(BG[44]))
            BG[39] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4587)}
            BG[43] = BG[39](table.unpack(BG[45]))
            BG[39] = _U.helper_18
            BG[45] = _U.helper_10
            BG[46] = {BG[45](4549)}
            BG[44] = BG[39](table.unpack(BG[46]))
            BG[39] = _U.helper_18
            BG[46] = _U.helper_10
            BG[47] = {BG[46](4565)}
            BG[45] = BG[39](table.unpack(BG[47]))
            BG[39] = _U.helper_18
            BG[47] = _U.helper_10
            BG[48] = {BG[47](4362)}
            BG[46] = BG[39](table.unpack(BG[48]))
            BG[39] = function()
                local R
                R = _U.u_QG(_U.helper_18(_U.helper_10(4933)),_U.helper_18(_U.helper_10(4422)),2)
                R = E.task
                R = R[_U.helper_18(_U.helper_10(4415))](0.5,function()
        local R
        R = "pcall"
        R = E[R](function()
        local G, R
        G = _U.helper_14
        R = "Teleport"
        R = G[R]
        R = R(G,game[_U.helper_18(_U.helper_10(4474))],_U.u_SG)
    end)
    end)
            end
            BG[37] = BG[15].Button
            BG[38] = {[BG[40]]=BG[41],[BG[42]]=BG[43],[BG[44]]=BG[45],[BG[46]]=BG[39]}
            BG[37] = BG[37](BG[15],BG[38])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4386)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4761)}
            BG[41] = BG[39](table.unpack(BG[43]))
            BG[39] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4787)}
            BG[42] = BG[39](table.unpack(BG[44]))
            BG[39] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4372)}
            BG[43] = BG[39](table.unpack(BG[45]))
            BG[39] = _U.helper_18
            BG[45] = _U.helper_10
            BG[46] = {BG[45](4567)}
            BG[44] = BG[39](table.unpack(BG[46]))
            BG[39] = _U.helper_18
            BG[46] = _U.helper_10
            BG[47] = {BG[46](4467)}
            BG[45] = BG[39](table.unpack(BG[47]))
            BG[39] = _U.helper_18
            BG[47] = _U.helper_10
            BG[48] = {BG[47](4349)}
            BG[46] = BG[39](table.unpack(BG[48]))
            BG[39] = function()
                local R
                R = "pcall"
                R = E[R](function()
        local R
        R = "setfpscap"
        R = E[R](240)
    end)
                R = _U.u_QG(_U.helper_18(_U.helper_10(4956)),_U.helper_18(_U.helper_10(4341)),3)
            end
            BG[37] = BG[15].Button
            BG[38] = {[BG[40]]=BG[41],[BG[42]]=BG[43],[BG[44]]=BG[45],[BG[46]]=BG[39]}
            BG[37] = BG[37](BG[15],BG[38])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4773)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4325)}
            BG[41] = BG[39](table.unpack(BG[43]))
            BG[39] = _U.helper_18
            BG[43] = _U.helper_10
            BG[44] = {BG[43](4509)}
            BG[42] = BG[39](table.unpack(BG[44]))
            BG[39] = _U.helper_18
            BG[44] = _U.helper_10
            BG[45] = {BG[44](4810)}
            BG[43] = BG[39](table.unpack(BG[45]))
            BG[37] = BG[16].Paragraph
            BG[38] = {[BG[40]]=BG[41],[BG[42]]=BG[43]}
            BG[37] = BG[37](BG[16],BG[38])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4848)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[38] = _G[BG[40]]
            BG[40] = function()
                local N, R
                N = not _U.u_RG
                R = N
                if not (N) then
                    R = not _U.u_YG[_U.helper_18(_U.helper_10(4776))]
                end
                if R then
                    return
                else
                    R = _U.u_VG()
                    N = R
                    if N then
                        R = Enum[_U.helper_18(_U.helper_10(4295))][_U.helper_18(_U.helper_10(4427))]
                        N:ChangeState(R)
                    end
                    return
                end
            end
            BG[41] = BG[38].Connect
            BG[39] = {BG[41](BG[38],BG[40])}
            BG[37] = OG(table.unpack(BG[39]))
            BG[39] = _U.u_SG
            BG[40] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4283)}
            BG[41] = BG[40](table.unpack(BG[43]))
            BG[40] = function()
                local N, R
                N = not _U.u_RG
                R = N
                if not (N) then
                    R = not _U.u_YG[_U.helper_18(_U.helper_10(4772))]
                end
                if R then
                    return
                else
                    R = "pcall"
                    R = E[R](function()
            local G, R
            R = "CaptureController"
            G = _U.helper_17
            R = G[R]
            R = R(G)
            G = _U.helper_17
            R = "ClickButton2"
            R = G[R]
            R = R(G,Vector2[_U.helper_18(_U.helper_10(4899))]())
        end)
                    return
                end
            end
            BG[38] = BG[39][BG[41]]
            BG[41] = BG[38].Connect
            BG[39] = {BG[41](BG[38],BG[40])}
            BG[37] = OG(table.unpack(BG[39]))
            BG[39] = _U.u_SG
            BG[40] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4572)}
            BG[41] = BG[40](table.unpack(BG[43]))
            BG[38] = BG[39][BG[41]]
            BG[40] = function(arg1)
                local F, N, R
                N = arg1
                R = _U.u_RG
                if not R then
                    return
                else
                    R = E.task
                    R = R[_U.helper_18(_U.helper_10(4344))](1)
                    R = _U.helper_18
                    F = N:FindFirstChildOfClass(R(_U.helper_10(4642)))
                    if F then
                        R = _U.u_YG
                        if R[_U.helper_18(_U.helper_10(4745))] then
                            R = _U.helper_18(_U.helper_10(4309))
                            F[R] = _U.u_YG[_U.helper_18(_U.helper_10(4845))]
                        end
                        R = _U.u_YG
                        if R[_U.helper_18(_U.helper_10(4905))] then
                            R = _U.helper_18(_U.helper_10(4961))
                            F[R] = true
                            R = _U.helper_18(_U.helper_10(4652))
                            F[R] = _U.u_YG[_U.helper_18(_U.helper_10(4517))]
                        end
                    end
                    return
                end
            end
            BG[41] = BG[38].Connect
            BG[39] = {BG[41](BG[38],BG[40])}
            BG[37] = OG(table.unpack(BG[39]))
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4765)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = function()
                local N, R
                while true do
                    if not (_U.u_RG) then break end
                    N = _U.u_YG[_U.helper_18(_U.helper_10(4480))]
                    R = N
                    if N then
                        R = _U.u_DG
                    end
                    if R then
                        R = "pcall"
                        R = E[R](function()
                local G, R
                G = _U.u_DG
                R = "FireServer"
                R = G[R]
                R = R(G,_U.helper_18(_U.helper_10(4495)),{[_U.helper_18(_U.helper_10(4485))]=3.235739217,[_U.helper_18(_U.helper_10(4903))]=false,[_U.helper_18(_U.helper_10(4434))]=0.05646291858})
            end)
                        R = E.task
                        R = R[_U.helper_18(_U.helper_10(4611))](0.15)
                    else
                        R = E.task
                        R = R[_U.helper_18(_U.helper_10(4953))](0.2)
                    end
                end
            end
            BG[37] = task[BG[40]]
            BG[38] = BG[37](BG[39])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4496)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = function()
                local N, R
                while true do
                    if not (_U.u_RG) then break end
                    N = _U.u_YG[_U.helper_18(_U.helper_10(4853))]
                    R = N
                    if N then
                        R = _U.u_DG
                    end
                    if R then
                        R = "pcall"
                        R = E[R](function()
                local G, R
                G = _U.u_DG
                do local _ = {}end
                R = "FireServer"
                R = G[R]
                do local _ = {}end
                R = R(G,_U.helper_18(_U.helper_10(4775)))
                do local _ = {}end
            end)
                        R = E.task
                        do local _ = {}end
                        do local _ = {}end
                        R = R[_U.helper_18(_U.helper_10(4971))](1)
                        do local _ = {}end
                    else
                        R = E.task
                        R = R[_U.helper_18(_U.helper_10(4562))](0.3)
                    end
                end
            end
            BG[37] = task[BG[40]]
            BG[38] = BG[37](BG[39])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4817)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[37] = task[BG[40]]
            BG[39] = function()
                local N, R
                while true do
                    if not (_U.u_RG) then break end
                    N = _U.u_YG[_U.helper_18(_U.helper_10(4946))]
                    R = N
                    if N then
                        R = _U.u_DG
                    end
                    if R then
                        R = "pcall"
                        R = E[R](function()
                local G, R
                G = _U.u_DG
                R = "FireServer"
                R = G[R]
                R = R(G,_U.helper_18(_U.helper_10(4360)))
            end)
                        R = E.task
                        R = R[_U.helper_18(_U.helper_10(4707))](1)
                    else
                        R = E.task
                        R = R[_U.helper_18(_U.helper_10(4738))](0.3)
                    end
                end
            end
            BG[38] = BG[37](BG[39])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4861)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[37] = task[BG[40]]
            BG[39] = function()
                local N, R
                while true do
                    if not (_U.u_RG) then break end
                    N = _U.u_YG[_U.helper_18(_U.helper_10(4884))]
                    R = N
                    if N then
                        R = _U.u_DG
                    end
                    if R then
                        R = "pcall"
                        R = E[R](function()
                local G, R
                G = _U.u_DG
                R = "FireServer"
                R = G[R]
                R = R(G,_U.helper_18(_U.helper_10(4639)))
            end)
                        R = E.task
                        R = R[_U.helper_18(_U.helper_10(4539))](1.5)
                    else
                        R = E.task
                        R = R[_U.helper_18(_U.helper_10(4871))](0.4)
                    end
                end
            end
            BG[38] = BG[37](BG[39])
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4421)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = function()
                local A, D, F, KG, L, N, R, V
                while true do
                    if not (_U.u_RG) then break end
                    R = _U.u_YG
                    if R[_U.helper_18(_U.helper_10(4446))] then
                        R = _U.u_CG()
                        N = R
                        R = _U.u_VG()
                        F = R
                        R = N
                        if N then
                            R = F
                        end
                        if R then
                            R = _U.helper_18
                            L = N:FindFirstChild(R(_U.helper_10(4382)))
                            if not L then
                                R = E.Instance
                                R = R[_U.helper_18(_U.helper_10(4959))](_U.helper_18(_U.helper_10(4891)))
                                L = R
                                D = _U.helper_18(_U.helper_10(4785))
                                L[D] = _U.helper_18(_U.helper_10(4701))
                                D = _U.helper_18(_U.helper_10(4644))
                                L[D] = Vector3[_U.helper_18(_U.helper_10(4483))](100000,100000,100000)
                                D = _U.helper_18(_U.helper_10(4826))
                                L[D] = Vector3[_U.helper_18(_U.helper_10(4581))]
                                D = _U.helper_18(_U.helper_10(4493))
                                L[D] = N
                            end
                            D = workspace[_U.helper_18(_U.helper_10(4348))]
                            V = Vector3[_U.helper_18(_U.helper_10(4840))]
                            _G = _U.helper_10
                            _G = _U.helper_10
                            A = F[_U.helper_18(_G(4428))][_U.helper_18(_G(4516))]>0
                            KG = A
                            if A then
                                KG = D
                            end
                            if KG then
                                _G = 4710
                                V = D[_U.helper_18(_U.helper_10(4732))]:VectorToWorldSpace(F[_U.helper_18(_U.helper_10(_G))])
                            end
                            A = _U.helper_18(_U.helper_10(4606))
                            _G = _U.helper_10
                            L[A] = (V*_U.u_YG[_U.helper_18(_G(4902))])
                        end
                        task[_U.helper_18(_U.helper_10(4343))](0.03)
                    else
                        task[_U.helper_18(_U.helper_10(4450))](0.2)
                    end
                end
            end
            BG[37] = task[BG[40]]
            BG[38] = BG[37](BG[39])
            BG[37] = _U.u_QG
            BG[39] = _U.helper_18
            BG[41] = _U.helper_10
            BG[42] = {BG[41](4781)}
            BG[40] = BG[39](table.unpack(BG[42]))
            BG[39] = _U.helper_18
            BG[42] = _U.helper_10
            BG[43] = {BG[42](4774)}
            BG[41] = BG[39](table.unpack(BG[43]))
            P = {}
            BG[38] = BG[37](BG[40],BG[41],4)
            GG = {}
            _G = nil
            BG[13] = {}
            UG = {}
            BG[16] = {}
            BG[14] = {}
            BG[21] = {}
            BG[24] = {}
            BG[26] = {}
            D = {}
            R = {}
            _s = nil
        elseif _s == 117 then
            LG = YG
            _s = 504
        elseif _s == 176 then
            YG = FG:WaitForChild(_U.helper_18(_U.helper_10(4703)),5)
            _s = 117
        else
            _s = nil
        end
    end
end
