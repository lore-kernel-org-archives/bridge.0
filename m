Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009504;
	b=pkDJS95NQsTOk5icsIVc1ZT4nn5Hlp/9qOOaTGadMdvRh0YsWND9+ENt6sgmyo7nWkqB
	 tTwzdLNNh3KwDmCNttiwF0lyEivpsmHSfJyqYRz8N+0fOzvnFbz/309ENPVnvQ9nMbVW2
	 s5U8J8Cq4jXnuaKwvNghZqa/Y9QcjC7lJxYrvOT+fWt4CLQJcKFjW1Se+An+HPXSK2zzo
	 ICuKDFddCBjgM/b26w24TNLZqiB3nKXrv9axw0FCXhOPqDENx+9m3ow+92mO7B9NDHdWp
	 bBxqd2gZZ35UJck5t5s+djHpz3WRfO7erRP47pFQp0TGcs2gqvBiX8YnZY31W4+c+Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009504;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Fki0+Yi531hszRei7vT3X/3g+iqUIoVVeJts/GksgPI=;
	b=uBo5U7khiMKMQl23x362qrV9CbRXiSL2R9rfKNgMu8SU1sUbo3V+R5wHkODUbQ09O4B0
	 C5fmEM/zO33uyQnFLVS20xneJd55mHYPv9JL0bNexsnT2M9CpcUsJwUYHi7y47SloPss3
	 anArC2qnF9z5WsE3D7nFzQQloQJJ6j8NMHCvyt7GYCKG/zbbZnbmEQKc+RXOwCeoxJ+ln
	 4GcIGI6cY+whkIYZwxTv6xQv+6fS8aY3nlFJs6tFFH7VxsO6FWy96d0KleI1VaX0hh4V/
	 hN2OXcTXdXMyv89qFYrwxAOJ2fQWKUAWpXwc7PQxH0Hs8qZrP/pE6utLDHgcZqqJn2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMXRC8iO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FECC606A31A;
	Fri, 11 Dec 2026 17:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMXRC8iO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797009504;
	b=z9FNJCawg/Laty05mS9gIDvEB4B/pmGb4mxJh9XXaQ1GNxB6OY2VSixwJcv9L8lh7DOi
	 qQC4P+9m6J6Mg3/T8Myb0Ttk1KqUEbLCyPHS6kIICWDYDEkKi46XEAaSpHhFzVyhXpjfv
	 1uGLU5TlPA47MsdecQPcWrb4LWPf984BuhB2gd0IyX6ZLzudqkDIMmtDF9mCuvxbVlIHN
	 mSpus8fbBp9G5P7ZRihimFUMIoAv81foZ+zPu5CT/7OzwI9QEoL6dN/6b5Whg1ynb9lkb
	 ROpIxfUJbdY9DMGZXZ7vycDNqkIecUslwDPZOGoggUSGE1tUGgZILL82ryU23x5AolA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009504;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Fki0+Yi531hszRei7vT3X/3g+iqUIoVVeJts/GksgPI=;
	b=Upk2frbM2OQN/fKOQoDkCq1/AFLB/UzxjsjuU1gM/NN9Xt8iNzfcvcBxXPgcUdGtpid8
	 qDi+E83bUE31jwGMWD78TTT1t8TsYEPSEbe8a7PGfNplHSpVv4jynwe4bvvP3UGJRVDHT
	 +91cCh6+37+ajtF1DN38wx2N+OS7oHiCTNwOVp1AUzgLlJmUuC74kYpMAF1B4MFO+leCl
	 hO8h+w36SVdLOkYsPHE6ruEJ2ebp6rPVvGtGcmQoKyRVNnF+BUTCdcgNljrHgepRb00gu
	 +3B5AmRHmRx79pdDpLz8ZL59cQXPBGVMiSHNKXDpcgzYzFbBT4UgmxiwfWtsePquspA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EE4C1F01562;
	Fri, 11 Dec 2026 17:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009504;
	bh=Fki0+Yi531hszRei7vT3X/3g+iqUIoVVeJts/GksgPI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OMXRC8iOdb+RApxy28j6/8k/RWv3bLay5M4qkyxLMzux/N4UnRj6YBmCdo6chV9FF
	 xyTB/8HJRhmkHytIfvlJFBGrKa+nV4flBSL7/Tecscf10J2soLIa3m55cTbMBdjzor
	 7RsCdvFVzHq9NPnb8heCX7RV1OOhD1hU3V1LRdx1UyHatmkp1VZz9uGj75nVmZqMzX
	 /QMH/R6vts0u+uzRrk+hsGI8GCWVBy/zFA52wxldcDdn4QIl8+XazuuwzYu/Z6Ninf
	 Gkm3ZItBhVo/wCqAq1tzA0VVREUN3M6b+saDZbCHopeui48MlKQdxDuoIn2JmBrD7s
	 JMj4k1tR5YuRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CC8B5293C;
	Fri, 11 Dec 2026 17:18:23 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH net-next v2 0/3] net: bridge, dsa: pair the MDB additions
 and deletions
Date: Fri, 11 Dec 2026 17:18:20 +0000
Message-Id: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIAFwwHGsC/2WOyw6CMBBFf4XM2mpbAj5W/odh0ZYBxkghbUWU8
 O+2uHR5Hzn3LuDREXq4ZAs4nMjTYKOQuwxMp2yLjOqoQXJZCslPrK81GxU5VhYyz3le6EYbiPX
 RYUPzhrqBxcAszgGqX+Kf+o4mJFLqauWRaaes6ZI1OGrJHnpFNqUd+TC49/ZpEhvvf34SjDPU4
 oxH3khR4/VFnwfuA0Zmta7rF5BwDOnbAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797009502; l=6993;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=PxLtlePmMn/dDyRfPPK8eQzz1EcXOcIPt/49Rv54Dqk=;
 b=mi2gtABt1jJwrLEr2hpxH5rF0Q0Irt4YiRrHpl5cQtfNckCc7eOCGxsMDQX5XaIdirnE9btlV
 WPmy5YArex+Bcc2lhcol2WH49RF6lG5IUtp3NiI2bL7LmtcVFAdbYHQ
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
in with a port mask per entry, as most DSA drivers have, and patch 3
fixes it along with them.

Patch 1 notifies switchdev only when the host or a port joins or leaves
a group. This also keeps the counts of DSA's CPU and DSA ports from
growing on every change. Patch 2 replays the whole MDB of a port that
joins or leaves the bridge, also with snooping disabled, and goes on
with the deletions past a failed one. Patch 3 counts the MDB entries of
DSA user ports, so that an entry stays on a port until its last group
is left, and deletes what is left of them when the port leaves a
bridge. A user port's deletion of an entry the driver refused returns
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

These ran on v1. v2 drops v1's patch 3 and makes DSA delete what a port
leaves behind; it has not been on the switch yet.

In an arm64 VM without KVM, bridge_mdb, bridge_mdb_host, bridge_mdb_max
and bridge_mdb_port_down pass with and without the series. In four runs
of bridge_igmp and bridge_mld on each kernel, their exclude timeout
tests failed every time, and their exclude -> block tests passed once or
twice out of four, with and without the series alike, which I put down
to the emulation being too slow for their timers. One run on v2 gave the
same: the four bridge_mdb tests pass, and bridge_igmp and bridge_mld
fail only their exclude timeout and exclude -> block tests.

On veth, which reaches switchdev with no driver behind it, a port group
added, replaced twice and deleted made 4 additions and 2 deletions
before the series and 2 and 2 with it; a host join added, replaced and
deleted made 2 and 1, then 1 and 1; and IGMPv3 reports EXCLUDE {},
BLOCK {S1} and ALLOW {S2} followed by a deletion made 6 and 3, then 3
and 3. v2 makes the same calls.

The dropping of an entry in patch 3 came out of a review of the series
with an LLM and was not seen at runtime. The deletion of what a port
leaves behind was tested on dsa_loop, given MDB operations that return
0 and a bridge knob that skips the deletion replay, both for the test
only: with 239.1.1.1 and 239.129.1.1 on lan1, lan1 leaving the bridge
deletes 01:00:5e:01:01:01 once, and after lan1 is back, adding
239.1.1.1 reaches the driver. Without the deletion, that addition only
raised the count to 3.

Four cases stay as they were. The replay skips every group of a port
whose MAC address and VID match an addition still in the deferred
queue, so a port that joins a LAG already in the bridge can get one
addition for two groups. It replays host joins of (S, G) entries, which
are never notified, so the CPU port can get more additions than
deletions. A replay of additions that fails partway is not undone, and
an addition still deferred when a port leaves is delivered after the
deletion replay, so the port gets an entry the bridge no longer pairs.
Patch 3 deletes such entries from a DSA user port when it leaves the
bridge; on the CPU and DSA ports they stay.

The analysis, the code, the changelogs and this letter were drafted with
Claude Opus 5.5 (Anthropic), which also ran the tests. I reviewed all of
it and answer for it.

[1] https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
[2] https://github.com/openwrt/openwrt/pull/27138

Changes in v2:
- Drop v1's patch 3, which processed the deferred switchdev events
  before the deletion replay instead of after it: a deletion queued
  between that and the MDB scan reached the port only after it had
  left, too late for its driver. Sashiko's review pointed this out.
- Patch 3: delete what is left of a user port's MDB entries when it
  leaves a bridge. Test it on dsa_loop. Update the comments on
  dsa_port::mdbs and on the address tracepoints.
- Link to v1: https://patch.msgid.link/20261208-mdb-pair-v1-0-eb19e70f21de@wizle.tech

---
Anatoliy Oleinikov (3):
      net: bridge: mdb: notify switchdev only when a group is joined or left
      net: bridge: switchdev: replay the whole MDB of a port
      net: dsa: count the MDB entries of user ports

 Documentation/networking/dsa/dsa.rst |  4 ++-
 include/net/dsa.h                    |  5 +--
 net/bridge/br_mdb.c                  | 35 ++++++++++++++-----
 net/bridge/br_multicast.c            |  8 ++---
 net/bridge/br_private.h              |  4 +--
 net/bridge/br_switchdev.c            |  8 ++---
 net/dsa/port.c                       |  1 +
 net/dsa/switch.c                     | 65 ++++++++++++++++++++++++++----------
 net/dsa/switch.h                     |  2 ++
 net/dsa/trace.h                      | 18 +++++-----
 10 files changed, 100 insertions(+), 50 deletions(-)
---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
change-id: 20261208-mdb-pair-65233035bfbc

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


