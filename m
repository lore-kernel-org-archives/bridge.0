Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864901;
	b=3DOZJRsHlSSrEHYUyVOMtCX4evpqtftMt4OAKDWQVVSpe6zoXYbExHDq4ezQKe6tBQZ/
	 VizreRzOCtF2CGTk4YUQ0smqYoQA26xYTc+q5mThy0ghZM1B0a0z5CpB0hkNI9CQNjWtc
	 7MGSQAO1ie24jSwYqZqFs8xmL3I30BqQSAudQGrFGx3NbUxy/NoG73h7C5e1VGxwmGpXy
	 +BqRgsNtnaFjSMP2PuZDmUMG9DFCtDHFKPC0yHV14WsrjNaQCCxd3GIADdjQKrhZiYY2e
	 KX4Byo8LCDUmGDjfSR6wYBEHHbnHd1LP+bbRs22kB8SuolLIqgdxSvCVeQBKFzXDHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fD9e4DCw89zEFdI/+2dCD3rzO3cofbOvAgLLF1LiwsY=;
	b=XdKcF9qJzjfezVUzyioPtrjaRTfe3oDMiFdvK/osStOb7M6X3m35QwTytuwKSOeJXwUS
	 FMORG4yHOUPyr5BJZXLu/d4+tWH29iadH43jLBfLPKcNZRkPdYhKoTsVODvWXGK8lPang
	 YCTIVkQULt7qMgnXZdcwoDXA8ls1q2n6QW4QJHoQxmZUquVHHSGLT1h6myTDStO/FnZ8G
	 7umr2YD4HWmVIP4Cr40FBaEScvVE0z2BdgqWFarx+0PoDo4Kf76v9TH+VbkAKaiZCluq2
	 /t4aDEV5Uwd3MI3rGhbJpPNhYbMNKDQTdlj2Xlwz4ocp/a6Jh2DKSQD6Z+TGnO+khWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpV1u4J0;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B811606A325
	for <bridge@lists.linux.dev>; Thu, 10 Dec 2026 01:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B811606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpV1u4J0
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso3148032eec.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 17:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864900; x=1797469700; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fD9e4DCw89zEFdI/+2dCD3rzO3cofbOvAgLLF1LiwsY=;
        b=EpV1u4J0R5KFENWzRvFuhRHpqwwXIvbg1zbNBc8nRKBMxkAcuIh259FdlvyOxsiA41
         3D1jVpiq7i0gGMmhc36o4xk5X8DxlkCGAgtSsFs7BGxMKNPFXYbenR6VznzgBYALoztv
         XWu67BC0D13ADdHelxB/ys6yzi/X9ufRNVbmjCKH07hLRGfw0eDr/wrQf2NEhMVJQwPC
         ElXsqSiYQQLBgUlkALsuYkhyiKJIw+HVZcTSToE7Tm0hLctcQMrG0NkAMHRNn/afe9Te
         dnbheP13SKzO8aVvbA20GUU6Ql/inBvmfBk5f5ITKMwS8gBQu/YaRtkRWCxCgsmG/EKV
         OHDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864900; x=1797469700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fD9e4DCw89zEFdI/+2dCD3rzO3cofbOvAgLLF1LiwsY=;
        b=itetPVbWQUm/2zPudau7pRxWRouBl/IDed3paI/jP5xYWD7crCEuA2vcJVUilMjl+c
         nsHoInZ2Vo4ic3djI5M3zaUvjG6w1uB7rz/xcf8nXAbWX4EiErd+GZIlHrHSs64kWTcx
         qSHVBuHTRKhVsR2jjtO3eryf3mW1JemDo1bbpjF2P66LPOzT56Jb0B+S2VmtDAmrxYQc
         f3nfFQ0JeDk57y8qP0+jDZy+DdJMHxxUbfmqRb18tT9nDtJS7iREaaNRVE08007k5imz
         ImDmd2/OTOhxZlVjSdYBPqJtYa/dS7fk43BuQQgFzfL5XnTinCcPryj7k89+b+NgV3bu
         iqIQ==
X-Forwarded-Encrypted: i=1; AL+hErG67VSUWxaioZqYRj5BZ4LHb2OHr+sHUPn2fIQ22R5iZsJfdiH5i+M2aDPU+CoQgPP6fQjIfi4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGEdaenXz0xMj62swopfV/ZzqsAu5WvWaZJxMI7Z1zKvhH9+J+I
	P/NHq9RjWHGXxmAAF1xt+HZ2LMOdUDboYyowx+rgleIa28nuMbEmKdvS
X-Gm-Gg: AZFdTZdT73PyW+vPN7DmBoYvX32cvR8K/rzOo9BP+GF8UJR4LQAECXA33Dm934ofAUa
	ainN2pB0WoXsAg3hnMzADNfu7miMLcXMIDcC1fe4DP7Nbfe6n6e/H7sK/0LHrX2yKa0hE6opT1n
	q/7DPEQeuqFZ2+7n1IAMmuEOZTRzw2v7ONpAHYpXRjd/NUEjc83LduGh8HuoqV/I3z9HMwA5mqE
	OFTAjErqJNt4ne+NxAPI2DZAuOMOEFT6X+o/MYQy3OTNRmT3CEnEJRNj2+CK5xW/Ja8reHTZ9ED
	FEVo6SKMs4bYiSZFFS2gFgNdhnq8hCAS4tNcXNhJ8bwzEYGcW6S4CdpBX8H2fXLvsXrhY2lpZCR
	HntY3ZckLegoctmnCYTWryGANBjRbkeM9anopom5gHvIb4YoHD3Dle+aocpONCCW7PehI1+kGpB
	XGiwHi7tIu549wUzHysSNFmf3DHdRKJaEBN6nampvbZpYh6/PRKE2nwijzPFtG2Dn/W86L08ul5
	orX5EtkeEu0D2PpinTOThKbToZKCmC/ETbEbZrgALRhqhvD9GBNLQIUsyKeQ/6FAinzorxUpl72
	6qndEfrJpZOBGXSQ155tQtI1lsumuxNz4C6pwp3ExNTg+gpA/dWYxR3PoNXOu+QmlzxUMTAx4T6
	ajA==
X-Received: by 2002:a05:7301:348f:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-389bc5d9c59mr4492688eec.31.1796864900087;
        Wed, 09 Dec 2026 17:08:20 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm13693822eec.7.2026.12.09.17.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:08:19 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v4 0/4] net: bridge: switchdev: fix the hwdom state of a port that stops the offload
Date: Wed,  9 Dec 2026 17:08:11 -0800
Message-ID: <20261210010815.1596371-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Koral Ilgun <koral.ilgun@adtran.com>

When the last offload of a bridge port stops while the port stays in the
bridge, the bridge keeps the hwdom of the port. Patch 4 clears it, as v1
to v3 did. Patch 3 keeps offload_count at 0 after -EBUSY, a case that
patch 4 makes reachable for a port that stays in the bridge. Patches 1
and 2 make rocker fail a bridge join, and ocelot a LAG bridge join,
whose offload fails, so the count patch does not make the WARN_ON() in
nbp_switchdev_del() reachable on them. A read of the other callers of
switchdev_bridge_port_offload() found that, for a port that br_add_if()
adds, each one passes the error on, or names a device that is not a
bridge port (prestera for a LAG, icssg for each port). Where DSA drops
an error, it does not unoffload later.

Patch 2 also fixes the end of the ocelot LAG loop on success: today,
when a LAG joins a bridge, only its first port joins, and the second
port that leaves the LAG hits the WARN_ON() in nbp_switchdev_del().
Other faults in the ocelot LAG notifiers, for example a LAG that leaves
the bridge is not unoffloaded, go to net as a separate ocelot series
after this one, because they need patch 2.

For rocker, a flag in struct ofdpa_port that skips the unoffload after
a failed offload would be smaller. But the port would then stay in the
bridge without a hwdom, as on net/main. A failed join matches DSA and
mlxsw. Only a bridge master gets the error back, because
ofdpa_port_ovs_changed() sets bridge_dev before the calls that can fail
and has no clean undo.

Daniel Machon reported that the fault reproduces on lan969x and that
v1 clears it, while he prepares a LAG series for sparx5/lan969x:
https://lore.kernel.org/netdev/20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net/

lan966x never unoffloads a LAG bridge port, because
lan966x_port_prechangeupper() unoffloads the lower port. That fix also
goes to net as a separate series.

Test: net/main 8a1263432522 plus a local change with empty LAG ops in
dsa_loop, x86_64 in QEMU (TCG), dsa_loop with tag protocol none, and a
QEMU rocker device with one port, cabled to a virtio NIC. A local knob
made nbp_switchdev_hwdom_set() return -EBUSY as with all hwdoms busy,
and a local trace printed offload_count and the hwdom. The tests ran on
net/main, on patch 3 alone, on patch 4 alone, and after each patch of
the series: the rocker test and a test with a frame that the knob marks
in three boots for each kernel, the other dsa_loop tests in one boot;
each commit message gives its results. The ocelot patch is only
compile-tested; no ocelot hardware was available. W=1 builds of
net/bridge/, drivers/net/ethernet/rocker/ and drivers/net/ethernet/mscc/
with allmodconfig, allyesconfig and an x86_64_defconfig-based config
show no warnings on net/main and after each patch, and neither does
sparse (C=2) on the four changed files with the x86_64_defconfig-based
config.

Not tested: ocelot hardware, so also the ocelot patch; a frame that
a switch marked with offload_fwd_mark, so also the LAG leave window and
the dsa_port_change_conduit() window; a port with TX forwarding offload
(mv88e6xxx, tag_8021q); a real -EBUSY (the knob replaces a full
busy_hwdoms); a failure of the first ofdpa_port_vlan_del() or of
ofdpa_port_vlan_add() in the rocker join; rocker with OVS; an offload
from a second switch; dsa_port_change_conduit(); mlxsw and the other
drivers that call switchdev_bridge_port_unoffload(); team; bridge VLAN
filtering; the error path of br_switchdev_port_offload(); an unoffload
while frames go through the bridge; the kernel selftests; lockdep,
KASAN and KCSAN.

Stable: patch 1 applies to v5.15 and later, and patch 2 to v5.14 and
later (git apply --check on the release tags). Patch 2 fixes a commit
from v5.12, so v5.12 and v5.13 need a backport of it. Patches 3 and 4 do
not apply before v7.2. Both have context from f76ae12b6ba3 ("net:
bridge: use atomic ops to read/change p->flags (III)"), so older trees
need a backport that adapts that context.

Claude Code (Anthropic) drafted this cover letter under my direction,
and I reviewed it.

v4:
- patch 1: names the count patch by its content, because patch 2 is new
- new patch 2: ocelot passes the error of a LAG bridge join on, and
  joins each port of the LAG (Sashiko, Medium, on v3 2/3)
- patch 3: names rocker and ocelot, and states the read of the other
  callers (Sashiko, Medium, on v3 2/3)
- patch 4: names ocelot and dpaa2-switch; corrects the receive side of
  the LAG leave window for bonding (Sashiko, on v3 3/3); says why a
  src_hwdom of 0 is not taken as "not forwarded in hardware"
- not named in patch 4: lan966x (Sashiko, Low, on v3 3/3), because its
  unoffload does not reach the LAG; separate fix
- rebased on net/main 8a1263432522
v3: https://lore.kernel.org/netdev/20261205024943.3657727-1-koralilgun@gmail.com/

v3:
- new patch 1: rocker fails the bridge join when the offload fails,
  undoes its join state, and ignores an STP state while the port is not
  bridged (Sashiko, Medium, on v2 1/2)
- patch 2: the rocker paragraph names patch 1
- not taken: Sashiko's Low point on v2 2/2, not to match a src_hwdom of
  0 in nbp_switchdev_allowed_egress(). adin1110, icssm, qtnfmac and
  icssg mark frames from ports without a hwdom, and the match of hwdom 0
  stops their duplicates.
- new test: the rocker join with the knob
- rebased on net/main e9d78fc6741a
v2: https://lore.kernel.org/netdev/20261203002451.517879-1-koralilgun@gmail.com/

v2:
- new patch 1: count an offload only after its hwdom is set
- patch 2: describe the receive side of the LAG leave window and the
  window in dsa_port_change_conduit(); read the hwdom once with
  READ_ONCE() in nbp_switchdev_frame_mark() and
  nbp_switchdev_allowed_egress(); name the mlxsw cases; add the tests
  of the self match and of frames through the bridge
- rebased on net/main c1c39137dcc3
v1: https://lore.kernel.org/netdev/20261124011639.990261-1-koralilgun@gmail.com/

Koral Ilgun (4):
  rocker: fail the bridge join when the offload fails
  net: mscc: ocelot: fix the error check of the bridged LAG join
  net: bridge: switchdev: count an offload only after its hwdom is set
  net: bridge: switchdev: clear the hwdom of a port that stops the
    offload

 drivers/net/ethernet/mscc/ocelot_net.c     |  4 +-
 drivers/net/ethernet/rocker/rocker_main.c  |  8 ++-
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 24 +++++++-
 net/bridge/br_switchdev.c                  | 70 +++++++++++++++-------
 4 files changed, 79 insertions(+), 27 deletions(-)


base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
-- 
2.43.0

