Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438990;
	b=tFhPlDw32vCQkT679UcK6uPpQtxyCFS6fNus2udcPz2wwoYIDgZ8p1+bvXMpDdy3DGqv
	 JHuTqEZQ65RHEccinm07X9wCkmfU1xMLySX5rzmRb7ZMs2xsdlM7dReEM9Zi9HAPeWTdQ
	 GKUjWh2SvSbnRwnU2cngjbWLGJFx5oyftSGqu/fuvJmnhneVmwO4eLfqyKCLPhcnk+Xq4
	 kSWZirUw36nVZskbYsc3QKTLVoSgMszzxRKHPlCYKVSef4FZANTfEq982g7mB6ThFEkcu
	 Sxtmo6mNKvC+3MLZz187Uvy3V53WH9K/fgqTm3pRuqDowzoNXBtLExFf5Itbaze8Jsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6sOcPN+6xhNFPko9EeAru5bUeKALxAB5+1M0JvaziCQ=;
	b=BDbGnYjrgn2GEuuUlmWmTiRBG7QKhZP2vvZypjzRc1icCUaaibcr+5t6ZBy6yGtrSnmc
	 vf99l4zCXc9Gax3P8XXgyls9AI2VJsyZFq2kfcvQ/KejPrnF8L+7c1/uQfGSFf0Sc6v0S
	 FQsSpDiPwTHeDiw03yOV0SdLb5tsiqtqemrm8x5bV6PqVLcD2xd9lObHDTC4/guzd74bh
	 z5L1j6jh5AWD2Uh70UzakjM3F05o4DXyy4s2rwtkQI/rKNbPNAUDTOyYt/kNq47cmOSV5
	 yOs50cmMma9NCTysi+hVh1AmKDnRi/k4EhZBi/3EgenIxxLksKzcYvUFDsTK6dJBRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4oXAs4D;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C372606A32D
	for <bridge@lists.linux.dev>; Sat,  5 Dec 2026 02:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C372606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4oXAs4D
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso2122382eec.1
        for <bridge@lists.linux.dev>; Fri, 04 Dec 2026 18:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438988; x=1797043788; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6sOcPN+6xhNFPko9EeAru5bUeKALxAB5+1M0JvaziCQ=;
        b=N4oXAs4DkoHmnhvtR40KmCRc4B8XZ4BQrW5ouR3m/mt7nfLg1/83PSHCWJrbLnGZyD
         zNExhB7NgQmfM9az4QIN8KGKOoxAWlHAACYGPMSqlezRv7CnyC8BLqA0+Rtqd/uDaggz
         CigPWmnLnGN6GTAPLgMQogyOmwkWo4ioWgW47/FyQp2kg/sqFFaQIJBRG0JRtLnCsKt6
         7xlv9deP5Yj3y3Q+hAdKoemQjC0Mgcy3xJXUGXUYWgiKMn5brLWfw0Pu4MQ2PMkzCSqb
         WlkELDQ27KTzU3OdOfodSp9ehNn5YFl5o01KRGvcukkWZBRzB6tRgpRTdDuIcvaDLFit
         BE3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438988; x=1797043788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sOcPN+6xhNFPko9EeAru5bUeKALxAB5+1M0JvaziCQ=;
        b=gzZgR3EiYGb6fJvLjsCZ79bYudFv85SebuSTS/xCkisRmu7lOGTRXmbsvwPV6hI9sS
         WJdGhMwDiSeyIB7AIiMp7hVSDtU4unqqfQPVfBL2edBbcCuhK96R6zOt3REdVqSQF4h0
         iLwdq1VJB6b2OvUHEAp555dA6e25t+pW7mav2CJea+ClOZ+pvwMHoF8q228fqqwiQbvf
         Ua+vWOVuc8sFBVk/bdDtbtjs2aQ34Y086QZkUhujumrE6tYFy8Y7OimaePTrxlNJda5L
         DguBK+p7N65PiveLy5ibwfuZFdS4u9a4vKa6/rQI3sJMsZ8yA+J9o2bFNeK3X3c9pndr
         jWAA==
X-Forwarded-Encrypted: i=1; AL+hErFjDhOfoeCux/OrgdTY92p/osV/4Yz48VkNJVU0L5++e2WZ7QV11KYUp24Z1v/kxQzoY4iQ5uo=@lists.linux.dev
X-Gm-Message-State: APuU4Z9yDiLSJJEGq9ejRM42VuBQp/vzhZQrXLpAauIcVh2TugZWzd0/
	PSRhPXD02upoLixO+yAhWRmSSoG/h2zUWzQDzApfnX7TJvyzVouL2TRS
X-Gm-Gg: AZFdTZfJs4kcbgw1LcqXjRy5sdJCrGJQIK4iAg2Zdr5Me+cdbTXf6YnDyb1wLx8u8zg
	SnWOYZNnMMtcWuQ9g/HCKDKf51c/gNUS2xhaA0aUCuzjnsuNNHHN11lEAnar4RevKRi1g402xMo
	c943M2bI/7IH2SkIym+b4FqLOOPuQC3UcmT7jgqtTc9qcJU/Q+Xtc8+zupeuStM6vCA2Qvxjn5I
	zdV6Cu5PZnMSgVcHlqbo8n6KubmpXQq89ONBBBG0Fv5Iht59b8FmFWOwDAqqXMKKmvc8UlE8x/M
	3eCos1kctlhjaxGyLm3bJTeuGp7o23ej295dDmK4RmD13kQlSrC7Xy3lAkAfUf0OD0wbbCPBhVS
	XEBs5KNnBdsDCNTxuqd8hxuZ41eG8gy7Midm1GRELTPNCe2apin7aoJ/JYabr/7PEod2SYsPOjp
	5kAxpqPEH20ez7yQykhjlNyxXfL5slY0m9aU8AZRkWNDlBNrCu53sd0a7QoRuvHxmLTqZoRrjmA
	Xl6q3xZk09yr4QAAuYqNX7w/l5FXHkn+KhcG3UCWqbLHohxusDOXgrZr4JRqc/Z+TSKtVY/Do1m
	/xNR7vwg06G0+939WROH4Vmt9c2AEWq8LI9oejxHQf37acxLWoYAin0Wosfl1VKjDnYogo6YFMo
	wgAAYbyRneKR2mnFljex+fsg=
X-Received: by 2002:a05:693c:63c4:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38752141f35mr3539955eec.20.1796438988255;
        Fri, 04 Dec 2026 18:49:48 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm17797155eec.10.2026.12.04.18.49.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:49:47 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v3 0/3] net: bridge: switchdev: fix the hwdom state of a port that stops the offload
Date: Fri,  4 Dec 2026 18:49:39 -0800
Message-ID: <20261205024943.3657727-1-koralilgun@gmail.com>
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

When the last offload of a bridge port stops while the port stays in
the bridge, the bridge keeps the hwdom of the port. Patch 3 clears it,
as v1 and v2 did. Patch 2 keeps offload_count at 0 after -EBUSY, a case
that patch 3 makes reachable for a port that stays in the bridge.
Patch 1 makes rocker fail a bridge join whose offload fails, so the
count patch does not make the WARN_ON() in nbp_switchdev_del()
reachable on rocker. The other callers of
switchdev_bridge_port_offload() pass the error on (read of the
source).

For rocker, a flag in struct ofdpa_port that skips the unoffload after
a failed offload would be smaller. But the port would then stay in the
bridge without a hwdom, as on net/main. A failed join matches DSA and
mlxsw. Only a bridge master gets the error back, because
ofdpa_port_ovs_changed() sets bridge_dev before the calls that can fail
and has no clean undo.

Daniel Machon reported that the fault reproduces on lan969x and that
v1 clears it, while he prepares a LAG series for sparx5/lan969x:
https://lore.kernel.org/netdev/20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net/

Test: net/main e9d78fc6741a plus a local change with empty LAG ops in
dsa_loop, x86_64 in QEMU (TCG), dsa_loop with tag protocol none, and a
QEMU rocker device with one port, cabled to a virtio NIC. A local knob
made nbp_switchdev_hwdom_set() return -EBUSY as with all hwdoms busy,
and a local trace printed offload_count and the hwdom. The tests ran on
net/main, on v2, on patch 2 alone, on patch 3 alone, and after each
patch of the series; each commit message gives its results. W=1 builds
of net/bridge/ and drivers/net/ethernet/rocker/ with allmodconfig,
allyesconfig and an x86_64_defconfig-based config show no warnings on
net/main and after each patch, and neither does sparse (C=2) on the
three changed files with the x86_64_defconfig-based config.

Not tested: a frame that a switch marked with offload_fwd_mark, so also
the LAG leave window and the dsa_port_change_conduit() window; a port
with TX forwarding offload (mv88e6xxx, tag_8021q); a real -EBUSY (the
knob replaces a full busy_hwdoms); a failure of the first
ofdpa_port_vlan_del() or of ofdpa_port_vlan_add() in the rocker join;
rocker with OVS; an offload from a second switch;
dsa_port_change_conduit(); mlxsw and the other drivers that call
switchdev_bridge_port_unoffload(); team; bridge VLAN filtering; the
error path of br_switchdev_port_offload(); an unoffload while frames go
through the bridge; the kernel selftests; lockdep, KASAN and KCSAN.

Stable: patch 1 applies to v5.15 and later (git apply --check).
Patches 2 and 3 do not apply before v7.2. Both have context from
f76ae12b6ba3 ("net: bridge: use atomic ops to read/change p->flags
(III)"), so older trees need a backport that adapts that context.

Claude Code (Anthropic) drafted this cover letter under my direction,
and I reviewed it.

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

Koral Ilgun (3):
  rocker: fail the bridge join when the offload fails
  net: bridge: switchdev: count an offload only after its hwdom is set
  net: bridge: switchdev: clear the hwdom of a port that stops the
    offload

 drivers/net/ethernet/rocker/rocker_main.c  |  8 ++-
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 24 +++++++-
 net/bridge/br_switchdev.c                  | 70 +++++++++++++++-------
 3 files changed, 77 insertions(+), 25 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.43.0

