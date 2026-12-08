Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760972;
	b=2hsQIwAE2SfpWxZmOexrfvaFQQUmoggzvDO65MYvGrXd520ououZXH3EXWhw5dsV4NOe
	 8Zy0WqIL5mUr5o5mieHcRehx558wS7avmZXw155V0HdEyt2t6Z3LgBlqW24V00Ef/fL9I
	 EeFHuAmJj9GNrCnjVugaNAAykxqP8xlidATPchKIvNheFX5Qwi3dkMmRe/p7itBUdccfN
	 ugFUWp4eyAGQ9RUH2lmJZZp0uyLiPEtL1PtWNNR8iQ1is4BaDkHRZ9npZX/kY9Op1niJY
	 myJ3t1GkEocIUiXZmYjhOnrN8/bf/V9X+7nw+LQCcdIRkMFdSUA4rwSIz8eXiggMnSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760972;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=M5LvwZRFNAxfG571tHvt++VDXz6skA/spsoPPtASp2c=;
	b=R8OSxo01X7hVpFHjOvk0/dctb5NbrF8oz5j52HbA47v2LoVK/P9SWusG5ejTmKw8Cw5V
	 1wlUhcIGsRE0pH8sy3sCVwvpwQNVANdD0WetQ6i5IcavI6gIKkAXA073QI1YNLBLw3CZa
	 1d9jamjZbqA/e7rlyEocLLkimZCXzzKdklQTMAQWf41iz19YCYuJYk4DM4L25nIPdxYQh
	 00wEBF9ejGaGg0AN5KtQc3IKhOfyr8Ksr5zuEBEg43PSOhhk8bT0BoaBKcJBbjiD85lGw
	 M/dxiC4aocqQ4jEGiwRgekqvfom6hHobhUsNpyibsC39cj71NsEyZ5K0nNySc3ZVMxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7558H8x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44933606A31D;
	Tue,  8 Dec 2026 20:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7558H8x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796760972;
	b=vobkQXBXJ4VnwvAJaGERv8JWJu1SRfS0oFlSY/O5yITk/A2a/LbC49Tgf742o7XvMdoA
	 /RAtfTyhjLvtMonV8T0uJAkMXbX2t8J8sGXdxVP54gnyuPjdj2mNhF55of7I9YaWAqb8I
	 14tUmw3+kOA8fgV9kMG8vc0Kb6ZjM+JNabfyLIOmfuOHf9RbaVUZKlil6hmhZF0p0QcI0
	 R2oStqSonux0qRwXp4EdUniDwLaqaNgvuEAYPkhKkwPQ2pAn6tc3VIHr15ZwUKDSrfg5Q
	 qRri02CLgojIkZORVs6db9RnRVuhLI6CmeDYV+c3iF4W3al956K6wZq8UhLli8mpatw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796760972;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=M5LvwZRFNAxfG571tHvt++VDXz6skA/spsoPPtASp2c=;
	b=dcpTtVzrLAE6RZ7iYXUUlUNJJ4tmIn89qy6hEaIpG9A1UaOejWhblpFOiZII1wUANuaB
	 9wHRDZYGj87pdswONNn0mm1sO1S6l57ybRaVHurmQAX01jObjZZbWWl9hBuA2TZBPjwZk
	 n4f4+NZV5l+SmA8VdbmhgIwPQdYqkt4jPX+aap1d5wHpaRCbElTVzZiaVzWsaErF7cf37
	 Afu8YJObuh161Ww1kbVkBnaqAo6p4p0XGP6sBVufWfTsIxqCb4T58bxmV4rT5zlRKUFqz
	 RsHbrgNnKSxfi1V474QjNLVYZWUYyETtwv4ThcEnU4/3SaydFGVBH1WJp6FTcNoRhzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FBE71F0092B;
	Tue,  8 Dec 2026 20:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760972;
	bh=M5LvwZRFNAxfG571tHvt++VDXz6skA/spsoPPtASp2c=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Y7558H8xv3mpwuivNSfZE3woVR9Zmj+HS6JWppfxTJbw2g+b18Glg0cniRIvjwrdY
	 Phs2ZrEF5Wx/wundlIAl+OJ3RKies0HWXkdlRBbaR29o/KHHMHZ4yoxMuPF7ooiymx
	 YGusODMwhONNoXCJFBvWAgzw+vo1cJ9gr18Y+C4YkOapQoLaLsu7FRXq4hlSH3nakx
	 S3ocIYfNh89avwPkISJkRZ67yzEgahbPdG68s+p03FlCceIGurg2gJ72iPwdJNC0eF
	 eGPMV1GJD1RtooQUOXnwEw8SBTF7zBLtk3kWeUV9El+VwoTzHv9qIjqwtZeBXKvnsG
	 Oi6Bhlj896l8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0F5B51533;
	Tue,  8 Dec 2026 20:16:10 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH net-next 0/4] net: bridge, dsa: pair the MDB additions and
 deletions
Date: Tue, 08 Dec 2026 20:16:07 +0000
Message-Id: <20261208-mdb-pair-v1-0-eb19e70f21de@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIAIdlGGsC/yWMQQqDMBBFryKzbmhMUEqvUrrIxFGn4CiTtAji3
 Zu0y/f/4x2QSJkS3JsDlD6ceJUC7aWBOAeZyPBQGJx1fevszSwDmi2wmr5z3lvf4YgRir4pjbz
 /Ug8QykZoz/D8P+mNL4q5lqqLIZFBDRLnOq3KE8t1CSxwnl8nPscglAAAAA==
X-Change-ID: 20261208-mdb-pair-65233035bfbc
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>, 
 bridge@lists.linux.dev, linux-doc@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796760969; l=5570;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=TIza7B36h2cccGSdZCxlXuYfEDay3Iadn0e+AHfRGL4=;
 b=wHMwIWID0grD2mtqkWqfIEJHsfIMlBEgo9SA10eeHjkiNpOcKWqR2tVgFnNjtjs2p3LFFFWFW
 5oBP1UY9HRqCCwFA65TVWW5gkrBjsqgpWWaoGGA2cRnvSIvdrRBZ7s2
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech

A switch whose multicast entries are keyed by MAC address and VID cannot
tell apart IP groups that share a MAC address: when a port leaves one of
them, its driver removes the port from the entry the other group still
needs. Answering a review of the lan9645x driver that pointed this out
[1], Jens Emil Schulz Østergaard showed that the driver cannot count its
way out of it, as the bridge also notifies switchdev of changes to an
existing port group, and that the fix belongs in the bridge: either
notify switchdev only when a port group is created, or pass the group
address in the object. This series takes the first way. The driver went
in with a port mask per entry, as most DSA drivers have, and patch 4
fixes it along with them.

Patch 1 notifies switchdev only when the host or a port joins or leaves
a group. This also keeps the counts of DSA's CPU and DSA ports from
growing on every change. Patch 2 replays the whole MDB of a port that
joins or leaves the bridge, also with snooping disabled, and goes on
with the deletions past a failed one. Patch 3 processes the deferred
switchdev events before the deletions are replayed, so that a queued
addition does not follow them. Patch 4 counts the MDB entries of DSA
user ports, so that an entry stays on a port until its last group is
left. A user port's deletion of an entry the driver refused returns
-EOPNOTSUPP, which switchdev does not report as a failure, and an entry
the driver fails to delete is dropped all the same, as the bridge does
not retry.

What user space sees changes in one way: the notification of a replace
carries the offload flags the entry already had, and a replace no longer
retries an offload that failed.

The problem showed up on an RTL9301 switch, with the rtl_otto DSA driver
of OpenWrt, which is not upstream, and its MDB offload, which is not yet
merged there [2]. The series was tested there, backported to 6.18. The
port mask of 01:00:5e:01:01:01 in VLAN 3 was read from the switch after
each step:

- lan25 in 239.1.1.1 and 239.129.1.1, lan26 in 239.129.1.1, then lan25
  leaves 239.1.1.1: lan25 stays in the entry and gets 100 of 100
  datagrams sent to 239.129.1.1, against 0 of 100 before;
- (*, G) and (S, G) on one port: the port stays after the (S, G) is
  deleted and goes with the (*, G);
- a port group replaced twice, then deleted: the entry goes;
- a host join replaced, then deleted: the CPU port goes;
- IGMPv3 reports EXCLUDE {}, BLOCK {S}, then TO_IN {}: the entry goes
  after the last member queries;
- a port in a group leaves the bridge, with snooping enabled and with
  it disabled: the entry goes, and after the port is back, a group
  joined and left again leaves nothing behind;
- the host joins a group, snooping is disabled, a port leaves the
  bridge and comes back, snooping is enabled again and the host leaves:
  the entry goes, and no failed deletion is logged.

In an arm64 VM without KVM, bridge_mdb, bridge_mdb_host, bridge_mdb_max
and bridge_mdb_port_down pass with and without the series. In four runs
of bridge_igmp and bridge_mld on each kernel, their exclude timeout
tests failed every time, and their exclude -> block tests passed once or
twice out of four, with and without the series alike, which I put down
to the emulation being too slow for their timers.

On veth, which reaches switchdev with no driver behind it, a port group
added, replaced twice and deleted made 4 additions and 2 deletions
before the series and 2 and 2 with it; a host join added, replaced and
deleted made 2 and 1, then 1 and 1; and IGMPv3 reports EXCLUDE {},
BLOCK {S1} and ALLOW {S2} followed by a deletion made 6 and 3, then 3
and 3.

Patch 3 and the dropping of an entry in patch 4 came out of a review of
the series with an LLM. They were not seen at runtime, and none of these
tests exercises them.

Three cases of the replay stay as they were. It skips every group of a
port whose MAC address and VID match an addition still in the deferred
queue, so a port that joins a LAG already in the bridge can get one
addition for two groups. It replays host joins of (S, G) entries, which
are never notified, so the CPU port can get more additions than
deletions. And a replay of additions that fails partway is not undone,
so a port that fails to join keeps the entries it got.

The analysis, the code, the changelogs and this letter were drafted with
Claude Opus 5.5 (Anthropic), which also ran the tests. I reviewed all of
it and answer for it.

[1] https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
[2] https://github.com/openwrt/openwrt/pull/27138

---
Anatoliy Oleinikov (4):
      net: bridge: mdb: notify switchdev only when a group is joined or left
      net: bridge: switchdev: replay the whole MDB of a port
      net: bridge: switchdev: process deferred events before deletion replay
      net: dsa: count the MDB entries of user ports

 Documentation/networking/dsa/dsa.rst |  4 +++-
 net/bridge/br_mdb.c                  | 35 ++++++++++++++++++++++++++---------
 net/bridge/br_multicast.c            |  8 ++++----
 net/bridge/br_private.h              |  4 ++--
 net/bridge/br_switchdev.c            | 29 ++++++++++++++---------------
 net/dsa/switch.c                     | 27 +++++++++------------------
 6 files changed, 58 insertions(+), 49 deletions(-)
---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
change-id: 20261208-mdb-pair-65233035bfbc

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


