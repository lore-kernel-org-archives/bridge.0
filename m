Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798841573;
	b=J8MJxn2b7svs8jP7e5bn/rxOwXvNH91k3N67WREP96X4eQqCTZM2rk8d86+x8lH35SuA
	 N2Eh96BdMVFeuujzPGxy0N4DKKWDvITzsI5bUEoafEmmxhBbV2m3tryBSrZOMaf0CZv7L
	 9uQKzbZYflGfO3o5yEtcVIDlEqaSSRiTMVxexqJx4En0w8vfA2bzBhlSKmtZPzVKdVGb8
	 jKhMJqosx0ukWEXHoflnnn3LP0v2ymicuA75o/Ll4vHwdD60ipz9Yo2XpXmWCVTnIAxjJ
	 88eRofRiWxkpoxcN5AUMxDFopR50A2fsg1DJJEDAlF51ctpn5TnTR/HasPdHlt5kaGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841573;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Js2OKHCZQjKwWnuj647PgxCf4H9eq2kdrTTEkh5Hb/Q=;
	b=QNJqZ/jrZyCpDnO6689kJW1QxiS/KKYcoIJrVg+zL3E1bcEbZ/XUoa6opteA93I62aF+
	 aAqpTXwymJGvAxTXuWru5a4CFjiV2QxdkHMKY2JNl4eYBaLPRkeivaKvLpu1QtEmHu1O6
	 AX0QMn0v5TURE/0pDjV/HbahJfhRoImxYReWyKyFPnrhlaywD8EYJSVaVTKFlpy+9pGYj
	 fyr6SHjpXIWGaIbGQViFFdtOllgibeBeo/vQKFgvfeobE79uIlesrOIQFW1WIW9PXId3a
	 3Jk/srEKkUNW1TNmLZDz44/3ixZIBs1wBX8064/IlZKVRTc88vLQaUJThk1c8VWXeUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRaX+alN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FFA606A31F;
	Fri,  1 Jan 2027 22:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRaX+alN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798841573;
	b=AC1GNkiSLqs/5EXXwFqDSxuZt9ro3VDKGKXueYW23OmR33iyettvldf/DvFDQ3tu814Z
	 OX/Vj+vDmnwYOk7uWfZipREXDtcVnIBXRWXutWqpcipNJMAcJuORzn5zuOLgyBKJMKMCf
	 X6sWkPrlwLe9dYyG7qWIbj3Ugk7fGng6HzdsP1rFjJOdDD/rgnQfEpe28U+34fgh/3a+E
	 uSdEl+DZsNq/L7KgtG9fQ9tdqhkZga1B8WbFOaLkp+epd8JIMlqwEtrbUotkxs7CuNuX2
	 QljJSlHWME6OOBsvTcrTSYeqqw+5TbCz5dOWAhB81gjPboYVXyqIz/JYj2bdv0epNHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798841573;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Js2OKHCZQjKwWnuj647PgxCf4H9eq2kdrTTEkh5Hb/Q=;
	b=FCEHoKflS4Wt+/iqANRThngBtyANOVCXLz3x6cDF5HTW93ky3AJwO3hYujNpI8k5Ucge
	 d+7ItKbjcLQ896PovianPWQ4lxxgLspN1AjnSvTfkfKiJgznDhBBe4zBopbWg2y8WGz22
	 pG/3S8Q4z4N5XxfwHyiYt5mwbyEk1KzuiuysQyWndEExqxJG+YfWwL4mqwj250Tydnk4l
	 UVBZ5QAxXbd9lZUWtS/lWJZkU9iv3h+9xTU2XbpSt2hoN3Qd2PEkqR2nEBW1VPPJswWCP
	 O9q1bOuysKSxco4NvOmC1I/y9mRxEn2xR6yRTG3B/esOHd4iM1TsTgaVwgN6GEFLcrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9676D1F000CA;
	Fri,  1 Jan 2027 22:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841573;
	bh=Js2OKHCZQjKwWnuj647PgxCf4H9eq2kdrTTEkh5Hb/Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mRaX+alNZxclAZV3DceLiNc7ZxsAcw0nom0s8X0kPRB5oee93KdDWdNiaGwV6sW2+
	 jAvMfQKdmC/4iATmxzthOP9hh1KpEx23A8SCuuevr6p8QNAW5zycVPieJymsUI3Mzx
	 H9RWtobIwYW7psTvl0ldKdHeik2gNLHbJRZ7BdDO1l6IxZbMeJbqBbKjQfw7+LcM1t
	 7eUMHda3lcOLalJ32dbHa/VpabBeUcZZ59uLy1RgXdA3BTU6rxeH1UvmyVg0fwl4WE
	 XTygRofZh/FTlzqgu61AdOIt3j6Y0Wh9QNGJMucm0KhSW0Yy8qG2zcOgoNvRldUJeu
	 SzPmu9tODiJuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6BD259341;
	Fri,  1 Jan 2027 22:12:51 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH net-next v4 0/3] net: bridge, dsa: track MDB memberships by
 cookie
Date: Fri, 01 Jan 2027 22:08:11 +0000
Message-Id: <20270101-mdb-pair-v4-0-d83b0911ad3f@wizle.tech>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAMsjOGsC/2WOzW7DIBCEXyXiXFIWEjv01PeoemDtJd6qwRFQN
 z/yuwfci6scZ2e+mb2LRJEpibfNXUSaOPEYiti9bEQ3uHAkyX3RQivdgFYHeepRnh1H2ey1Mcr
 s0WMnSvwcyfNlqfoQgbIMdMni889JP/hFXa5NNYsukcToQjfU0xj5yOH15DhUd+CUx3hdfppg6
 Xuen0AqSQiWWuU19PT+y7dv2mYqnXV10isSYEXqQnrvwbd6hwbgiTQrUrcr0hSyOVjbWmfRUvO
 PnOf5Aeb3/xNPAQAA
X-Change-ID: 20261208-mdb-pair-65233035bfbc
To: Jiri Pirko <jiri@resnulli.us>, Ivan Vecera <ivecera@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: netdev@vger.kernel.org, bridge@lists.linux.dev, 
 linux-doc@vger.kernel.org, Florian Fainelli <f.fainelli@gmail.com>, 
 =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798841569; l=8582;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=t+WurM3WHh4eSxoiPR9RTJJwoife+kb0MT8XqCvv+dA=;
 b=FgT2hblI8Ya7T7xFwM7K52JXy7Le6hKF/mT+U29NxD4uR3LeOMar08Z9TPnhU6giXO+j5xOLY
 3IaDX8vXfXBBQGXIHVEk6i8ZRgNdj3q3mSX2ixT/+bef5O7QH4XdPl8
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech

A switch whose multicast entries are keyed by MAC address and VID cannot
tell apart IP groups that share a MAC address: when a port leaves one of
them, its driver removes the port from the entry the other group still
needs. Jens Emil Schulz Østergaard showed in a review of the lan9645x
driver [1] that the driver cannot count its way out of it, as the bridge
also notifies switchdev of changes to an existing port group.

Nikolay Aleksandrov suggested to give each membership a cookie. Patch 1
gives each port group and each host join one, and passes it in the MDB
object. Patch 2 makes DSA count the MDB entries on all ports and hold one
reference per cookie, on lists. Patch 3 replaces the lookups in these
lists with rhashtables and changes nothing else, so patches 2 and 3
compare the same implementation without and with the hash tables.

Patch 2 keeps two questions apart:

- Who needs an entry: the references. A repeated addition does not take
  another one, and the deletion of a membership that the port has not
  accepted does not drop the one of another group.
- What the hardware has: a repeated addition always calls the driver
  again. So if two groups share an entry and the hardware loses it because
  the VLAN is deleted and added back, a replace of either group installs
  it again, and the count stays at two.

If a driver fails a deletion or the rollback of an addition, the port that
failed keeps the entry without references. The next group with that
address takes it over. Otherwise the deletion is retried when a port
leaves the bridge, only on the ports where it had failed.

Drivers other than DSA see one new field, which they can ignore. DSA
drivers can now get a repeated port_mdb_add() on CPU ports and DSA links
as well, as they always have on user ports.

br_switchdev_mdb_replay() still stops at the first deletion that fails.
DSA deletes the memberships that this leaves behind when the port leaves
the bridge. A patch that makes the replay go on follows separately, as it
is not specific to DSA.

Time in br_switchdev_mdb_replay() under rtnl_lock in an arm64 virtme-ng
VM (TCG, dsa_loop with no-op port_mdb_add/del ops, median of 3 runs via
function_graph) when a port joins a bridge with N host groups (replay)
and when a port with N port groups leaves it (teardown), before (patch 2,
list) and after patch 3 (rhashtable):

  groups   replay (list / rht)      teardown (list / rht)
  ------   ----------------------   ----------------------
      16      2.5 ms /   2.4 ms        1.3 ms /   2.4 ms
     256     28.7 ms /  17.1 ms        8.2 ms /  14.7 ms
    1024     63.7 ms /  64.4 ms       39.2 ms /  55.9 ms
    4096    383.7 ms / 236.9 ms      311.7 ms / 200.7 ms
    8192   2230.3 ms / 490.0 ms     1132.5 ms / 395.5 ms

Tested in an arm64 virtme-ng VM on net-next (all three patches build
cleanly with W=1 individually):

- bridge_mdb.sh, bridge_mdb_host.sh (3/3), bridge_mdb_port_down.sh (1/1),
  bridge_igmp.sh (17/17) and bridge_mld.sh (15/15) all pass.
  bridge_mdb_max.sh passes 73/79; the 6 failures are in
  test_maxgroups_too_low() on ctl4/ctl6, where the test script itself
  calls bridge_maxgroups_errmsg_check_cfg instead of ..._${CFG} on a
  control-plane add that has no netlink extack.
- On veth with ftrace on switchdev_port_obj_{add,del}: IGMPv3 EXCLUDE {},
  BLOCK {S1}, ALLOW {S2} followed by delete still notifies on state
  changes (6 additions and 3 deletions), as before this series.
- On dsa_loop with test-only MDB ops (supporting -ENOSPC injection on
  port_mdb_add and -EIO injection on port_mdb_del) and a test-only knob
  to skip the deletion replay, traced with dsa_mdb_* events:
  - two groups sharing one MAC (239.1.1.1, 239.129.1.1) on VLAN 10
    produce add_hw and add_bump (refcount 2); deleting and re-adding
    VLAN 10 followed by a replace of G1 calls add_hw again without
    bumping the refcount; deleting G1 then drops refcount 2->1 (del_drop)
    and deleting G2 calls del_hw;
  - failed port_mdb_del (-EIO) keeps the entry on the port without
    references; when the port leaves the bridge, the deletion is retried
    and succeeds (del_hw err 0) before DSA_NOTIFIER_BRIDGE_LEAVE;
  - failed add of G1 (-ENOSPC), successful add of G2 on the same MAC,
    then del of G1 leaves G2 untouched (no driver call); del of G2 calls
    del_hw;
  - host join + port join on an L2 group (01:00:5e:02:02:02, VLAN 10):
    deleting the port triggers br_multicast_sg_del_exclude_ports(),
    which now notifies of the host leave and retires its cookie; a second
    join/leave cycle starts from a fresh add_hw with no leaked references;
  - port leave with the deletion replay skipped flushes both references
    cleanly (del_drop + del_hw), with no kernel warnings in dmesg.

The code, the changelogs and this letter were drafted with Claude
(Anthropic).

[1] https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/

Changes in v4 (after the review by Nikolay Aleksandrov):
- Track what the hardware has separately from the memberships. A replace of
  a known cookie calls the driver again instead of being a no-op, and does
  not change the count. A new group with the same address calls it too if
  the last call failed or the VLAN has been deleted since.
- Keep an entry whose deletion or rollback failed, without references, on
  the port that failed, so that the deletion can be retried. v3 forgot it.
- Retire the cookie when the host leaves an L2 group because a port left
  it: br_multicast_sg_del_exclude_ports() now notifies of that leave, so
  repeated joins do not add up references.
- Drop v3's patch 2 and keep the notifications for IGMPv3 and MLDv2 state
  changes, so that these can still retry an addition that had failed.
- Move all hash tables to the last patch, and measure the replay and the
  teardown with and without them.
- Link to v3: https://lore.kernel.org/netdev/20261227-mdb-pair-v3-0-689979a9b9e6@wizle.tech/

Changes in v3:
- Identify memberships by a u64 cookie in struct switchdev_obj_port_mdb
  instead of counting per MAC address and VID (Nikolay Aleksandrov).
- Compare the cookie in the replay's check for queued additions and on
  the completion of an offload.
- Notify switchdev of a replace again, with the same cookie, so that it
  still retries a failed offload, as mlxsw needs. The changes of the
  offload flags in v2's patch 1 are gone with that.
- Do not pass the host joins that (S, G) entries inherit from (*, G) to
  switchdev, neither in the replay nor in a deletion through netlink.
- Drop v2's patch 2. The replay stays off while snooping is disabled, as
  lan966x and mlxsw need.
- Look up the MDB entries of DSA ports in an rhashtable instead of a list.
- Undo an addition on the other switches of the tree and on the conduit if
  one of them refuses it, and let a deletion reach all switches even if
  one fails it.
- Delete the leftovers of a port before DSA_NOTIFIER_BRIDGE_LEAVE, also
  when joining the bridge fails, and delete them from the DSA links of
  other switches, the CPU port and the conduit too.
- Update all comments on the address tracepoints, and dsa.rst.
- Link to v2: https://lore.kernel.org/netdev/20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech/

---
Anatoliy Oleinikov (3):
      net: switchdev, bridge: add membership cookie to MDB objects
      net: dsa: track bridge MDB memberships by cookie on all ports
      net: dsa: index port MDB entries in an rhashtable

 Documentation/networking/dsa/dsa.rst |  18 ++-
 include/net/dsa.h                    |  20 ++-
 include/net/switchdev.h              |   6 +
 net/bridge/br_mdb.c                  |   3 +-
 net/bridge/br_multicast.c            |  30 +++-
 net/bridge/br_private.h              |   3 +
 net/bridge/br_switchdev.c            |  28 +++-
 net/dsa/dsa.c                        |  25 +++
 net/dsa/port.c                       | 289 +++++++++++++++++++++++++++--------
 net/dsa/port.h                       |   9 +-
 net/dsa/switch.c                     | 254 ++++++++++++++++++++++++++----
 net/dsa/switch.h                     |  11 ++
 net/dsa/trace.h                      |  27 ++--
 net/dsa/user.c                       |   2 +-
 net/switchdev/switchdev.c            |   1 +
 15 files changed, 605 insertions(+), 121 deletions(-)
---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261208-mdb-pair-65233035bfbc

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


