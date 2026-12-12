Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037309;
	b=vIPKBB9QRlB67Tz0aQkd8lEkQ1dveGOSUi/rfXU9mnn/IeIbppf8tmVpSD6dgT/tRRwA
	 LFJB06Oc4T9AtFLTlssEgS2tx0I/9nEYNJRMrChhjs01h024CTlQ2fz1c9yQi2HNIPN+y
	 Z2o7pSSzcP9VywNTqyoUv1Z8+OeLCtvNP39fcutGxuNA16L5/n47tOnKkKwo7uWDyfU6E
	 IVMd+gDSU4gE4Z+2Z7XrqdRFCODZo7EqbO1+v33kV/VW2yHJkOfVnMvpuouJidfaPbV6a
	 1Ulp8aO56WABxhUFRnK4v1K69oCgtL2NXtycWXqMEVXm8prsmXJH6MY/1naffqrWRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfLrDyGvlkuNMJ8eGdSKgfXbAwOgTCV8N3z+2uLfDhs=;
	b=pmFKw1t4wQ2iMpWTRQ25h3EstvbqM4Q24ixsILyss1qhIH75P+YLQfnK60b2qsXx73Ij
	 WqeClHD7b4XVSxoANQwfjLPPO6xGZYYhB42QUACKqz85gZJMW23eKgkBToizoGUf33va6
	 uwHINhuPsZ7XGgOIOyy3gk1+EMzAj3792TSseclZA8A1Yf+jBdfGh5BadsqnB5tN6A4dN
	 k1Hl0K5JxbN+0ZAq+rieqpBB1Ce0c0pKfCd88SlAho0uuybsQmLjcJ2Maqh832QxOjPso
	 rDtQ7/R3ew7qynRvJyGPQqRa2Yg92bOAku0/rvE1hMMm2UJX07XRRDMqH7bZ+AOehdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQdA2Ha0;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F28606A31D
	for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 01:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQdA2Ha0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so3215244eec.0
        for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 17:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037308; x=1797642108; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfLrDyGvlkuNMJ8eGdSKgfXbAwOgTCV8N3z+2uLfDhs=;
        b=oQdA2Ha00wOiWDV3KIk+0OUxN8xG2rFeT1y41gSqwQyQK7poZXxX+Epsan3mI7RWQ6
         kvqOvhkj4afgJUN569JOTbeLZjuDIbyIzSwt/3HftBb8XE6ShpAFXGtXz7B4PzZylXsT
         rvHa+GNqFwjNLWX6qW8kNWjiHyuRaL7Y0jgweuJ2UaWx8GNiLB8bJruLMbH9JvjLuiMQ
         fgjQmi+FN/7L//xQzUkufxLBA+7sNDxjvY3dRShoAziZU8aWPSnK+9BjEtOAz1QK7/6o
         rUBXNd+nQtN6g0l4j2/KrpqieL333Uus6AVNHcg6LOotKjhKb0DxJP9sWiHVUUb3yAc/
         d1QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037308; x=1797642108;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfLrDyGvlkuNMJ8eGdSKgfXbAwOgTCV8N3z+2uLfDhs=;
        b=LoOtOZ3hfBkV7c/io71k6ECmrsX8j+wjM4z+RKc5OntHzTA5R+i6ozFgc5j/vPFA1F
         +hoDyUfdrEAglYjjOcTZOCcPxDB2Nn/6Uk8iv5jaxtOEdwYSoPkrDjXbAomA95hmbNAp
         I/ZVO087HelHjhHlzryqWLGhygxvpBHb+iRCSEVWacC5mH2aIfk948nbNEsMz6eJ+UXc
         rJI4qB3oSJC4vsruH7iOqSMIh3FBB28xmhgNP67isPXAHVO+U3y2SxndInpJrc82Mwng
         +omLuhvvyyYTaJ9Nvr1WPVQ5ZSTqVGhEs7sLUNGzEh5MTqFAk0LmWhI2nXdMmOhwxyMD
         wVQg==
X-Forwarded-Encrypted: i=1; AL+hErEN+blE8vQljKnyc3dxvaKKKYh/Yvcw1k+sTGGrY3tmDsiX+G7ZSs7BaBvTYLRrEcrc1r9Izd0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFN3i9Ycqd2NCXPus3e9XzyuQZtuwNr1beUbW6KVuhp6ep1nm1Z
	18u6AfBz9sd9KSuGJr1Qt0vmD9ToCkfLcuGHPpqJRo3MjEC6xlZvRwit
X-Gm-Gg: AZFdTZc3vjkvpduvNr72BSMTBW1776sWoCPg0fKDazbVRT1ErllCQg9Yqn00Lz9OOQT
	3QiNgmz4eXX6lBJ2xphKR8kD4sTkk6S0dUsVW9tmgoNXNSwtITQFmajSPACE8C77u+Xn4vRcuoB
	AB3HCmAiBT9s0t0bcDvwYEbn28dxknJgtShbiL2axBq93xxPQA6+RvQbsxlOpF/KNRzvjZ/QOJg
	+W8bsJEn9o7HKh0UA9TdPdD0sesffTmyhfINs+6Hfh7Au2t+J7JqFQvbuXROHYtLCIN+cDMKVha
	SujjA83gJW0MoYfAu626Cs+R8i0XJ5JsLMZjsCrS86arG5/puRtop05kdibbE4zVxyznryI++Tm
	MiQXHfGcU/OuXsK9WZXEEMPZtX9KWHE/SW42e1R5xJCj9rf8vQd358jOYv8rqcDUbQ4BL7MkAwP
	wBJwBizTqz8nfTnRvjSZRe0MNFyLtHKmMsSj3ZDb6BFcPIrJwWfhRhPCMDnaj/woCg6FCJM8HE2
	gUntFyN+ZkqUZsTWEY5lDb6sy06kmzkvDdzWUr4PoJW3HQRVfiWDJ7BA1NFZW3iPXon0AA4qyih
	yPMcQmL+MXDH1UGjZqaT7+Dihi+//K7bSNEGaSIFaRJ1e2HrnqV0Ep10BrZpdbVS5kXi/2CylTg
	3u8mWjj3UX0BdJDpe5T6lUqI=
X-Received: by 2002:a05:7300:1491:b0:387:6eb0:fc90 with SMTP id 5a478bee46e88-389e35ee953mr4141204eec.16.1797037308069;
        Fri, 11 Dec 2026 17:01:48 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:47 -0800 (PST)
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
Subject: [PATCH net v5 0/4] net: bridge: switchdev: fix the hwdom state of a port that stops the offload
Date: Fri, 11 Dec 2026 17:01:38 -0800
Message-ID: <20261212010142.3570196-1-koralilgun@gmail.com>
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

Patch 2 keeps the end of the ocelot LAG loop after the first port on
success, so only the first port of a LAG joins a bridge, as on net/main.
It makes ocelot_netdevice_pre_lag_leave() unoffload the LAG only for a
port that joined the bridge, so that the count matches. Without that,
the second port that leaves the LAG hits the WARN_ON() in
nbp_switchdev_del(), and with patch 4 the LAG can lose its hwdom while
its first port still forwards. v4 made the loop go over all ports. The
Sashiko review of v4 showed that such a loop also needs a skip of the
lowers that are not ocelot ports, an undo of the joined ports after a
failed join, and a leave of all ports when one port fails to leave.
These changes and other faults in the ocelot LAG notifiers, for example
a LAG that leaves the bridge is not unoffloaded, go to net as a separate
ocelot series after this one, because they need patch 2.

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
each commit message gives its results. These tests ran on v4. v5 changes
only the code of the ocelot patch, and the test kernels do not build
ocelot. The ocelot patch is only compile-tested; no ocelot hardware was
available. W=1 builds of net/bridge/, drivers/net/ethernet/rocker/ and
drivers/net/ethernet/mscc/ with allmodconfig, allyesconfig and an
x86_64_defconfig-based config show no warnings on net/main and after
each patch, and neither does sparse (C=2) on the four changed files with
the x86_64_defconfig-based config.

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

Stable: patches 1 and 2 apply to v5.15 and later (patch --fuzz=0 on the
release tags). The error part of patch 2 fixes a commit from v5.12, so
v5.12 to v5.14 need a backport of that part. Patches 3 and 4 do not
apply before v7.2. Both have context from f76ae12b6ba3 ("net: bridge:
use atomic ops to read/change p->flags (III)"), so older trees need a
backport that adapts that context.

Claude Code (Anthropic) drafted this cover letter under my direction,
and I reviewed it.

v5:
- patch 1: states what the deferred ageing time does to the ageing time
  of the switch, and that the undo can give the port another internal
  VLAN ID, as each leave does (Sashiko, Medium, on v4 1/4)
- patch 2: keeps the end of the loop after the first port, passes the
  error on, and unoffloads a LAG only for a port that joined the
  bridge; new subject; the loop over all ports moves to the ocelot
  series (Sashiko, High and Medium, on v4 2/4)
- patch 4: names the dpaa2-switch LAG leave window (Sashiko, Low, on
  v4 4/4)
- not taken: Sashiko's Medium point on v4 4/4, to keep the hwdom while
  the driver still marks frames; as on v3, the window lasts for one
  RTNL operation; patch 4 now also names the rejoin interval of
  dsa_port_change_conduit()
- base unchanged (net/main 8a1263432522); the series also applies to
  the current net/main, 035e85510185
v4: https://lore.kernel.org/netdev/20261210010815.1596371-1-koralilgun@gmail.com/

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
  net: mscc: ocelot: fix the offload count of a bridged LAG
  net: bridge: switchdev: count an offload only after its hwdom is set
  net: bridge: switchdev: clear the hwdom of a port that stops the
    offload

 drivers/net/ethernet/mscc/ocelot_net.c     |  7 ++-
 drivers/net/ethernet/rocker/rocker_main.c  |  8 ++-
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 24 +++++++-
 net/bridge/br_switchdev.c                  | 70 +++++++++++++++-------
 4 files changed, 83 insertions(+), 26 deletions(-)


base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
-- 
2.43.0

