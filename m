Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585140;
	b=s8R3reej5mBln5pSAmFj/axRVOdQ2wR7l5JVkyf2wJs7gmiRwIxbWlwB/cV0OJPb2Lun
	 t6ZDZI3MUq2RA++8I+KQVRstUkJnNj0Hde5g0XAqn835lx2+hTxZrrlj+DKsyn2rKGh8e
	 0JSNgODjB34Hibea9utecTlnqCeZxS2OOu/NrPRSj6QNwMJ0TVd5WHifUMOl/jPJNo2Py
	 nSJMhP5nSuBBY+XohS4qshtadvAUN0wNxpd99Zg/SK7v3jEXCKOf8KlfMqxo+UxRv1kIQ
	 ND4M/uHxC61U+dzgKF8Siqq5gQ9YFww4Qijl+R/uxNNt3wSgpToE6P9ffk9hUBe1NHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kgze+7r/u/F+oF3yrtIymvsaEZnotd+9GlAIcDfT4lQ=;
	b=oT1qP4qLc+lyESxIpCz3T46Bj4YY7pqLYfDXFxVkotUtFyZ8ygysmqua9UIqxqqqnYfP
	 JMR+7O6idLT6Pjtsl4UiczUZOV6UXcy1tl5cAncBL3dwXq6/5XTXRWhFJH26rSKQRchLV
	 hhOf46ayS0ZQ78KQA+2UP9DHVFdczBtBsojOuGgiVXRmlqeT6Rh7PfANzb24hTAhYN5yQ
	 rz9qHKBwQCyRxn7qYHPUMmrV35v4u65TVcgssLP92C3SOzpK2v09TJcgnuB8Nm9wFHvF2
	 45R2zdLZ0/zF1NLnDZ8v3On+4+lsdzLmnyC5MUMvXATEPHxTmeoo4Udrf2xSeEUn6hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="AfYIn/MQ";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837DE606A331
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 09:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837DE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AfYIn/MQ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so2093704a12.0
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 01:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585139; x=1798189939; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kgze+7r/u/F+oF3yrtIymvsaEZnotd+9GlAIcDfT4lQ=;
        b=AfYIn/MQp6ar/q7Y9y+lE2scrVUUMmISPjQVYAthgzTWDqwFUeKhAmeWRKSpm/aFT7
         8z35KjNG3mZyPzWhtWDJBQUn3eYa8fOvpi6oCLfBC2ElFzK2Tmks1YuwKgBGAWYciw3Q
         +8K1i0HYoCrdXD37tWUEbpyvHRxlm6mcDy7cR2ncU2UOsPhpIc6MuGzD/Ny/bW3QqJxT
         cBPcQxUePMITiDkbe2JqlOsct86j8K0MKudOXUicbLSqFCPMEp348FCaGrAoR2v/XDFl
         7NItahDj1wpB+mqJPppDHoKw5fi7t//LyjvX4exGNB59gOrTAABb9QzgFGzjRebb/t01
         Jt6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585139; x=1798189939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kgze+7r/u/F+oF3yrtIymvsaEZnotd+9GlAIcDfT4lQ=;
        b=ECo2aBvhZHtdiic/JUCoL/rfu0su6RamLq0W3S11eqPk67TZgzJhQc4eevbKcU/4g3
         KN8cWl2u+1sdHDiuf59L3hCL2eqTqMh25rRHAszmPXndSixWWRB3cNLAhPWft6umf11j
         gpwuj1KA24tENbpsOCqSyvLV4/3xj8EHcNmDuICpWQ/xEzpapK15J8ZkatibV88Lkp1Q
         Nib0KYayJtLD159u2Ybosr5PWM1Uc/BGYE/WQLFgN8TQUXn0EPlkUkZ/jDwO+2oXpM6e
         MNDjxUFqyer2BluDxzr9+rX4tmiKR+QOpNVuUU9T3f8ZtmDR/s9MSQawW350r7HLmAc5
         GrHA==
X-Forwarded-Encrypted: i=1; AL+hErGMktY3Wqi1rYSE5CSFuXt/Pk4elYj2hVtBLQXplrNgci5PcvnIYF9Xwsj1OTZfEFW+hn3LWHw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGNHNdRpLZOBhwMgRO5lYuBMUnjFc1C4lDe6Y36BCyxtxPMD3yD
	S/m1StatYtQr88rpQ+cno0N0IKtZZQ1SrIIJNYhqpqD6qApIJLVmLVVXs5CzyAQ2bw==
X-Gm-Gg: AZFdTZdrJfPeI2I7tfbfcTRAQ+RoTSiDkbAyZcRGeQhPK2chfCEnGKQ2WF8YDTVF4OP
	nZbgV+IVERaNgdJvkV/SJYww4wEX1fkrFJRhF6/slB2rnxnfHDURz5kWMnNgUcrPlfY7FAs72lS
	aWXiLM4F2g/Xe71IQ2IuxZ4P+fnYl+bjY/LJerFwn4zu1vfo/6BqVOifkp7w3H2GhVHkZNCUwFI
	EaaxuM47u2E0YaSCpOADrHW6Udz2kvUP59tsRQDP2jPaq8ayWQXEZivQmOTGDAmMWGtBPYYvyob
	szL8svMBDXOBn3zhPgJCUgutuNnoRQsOpu66ByzuBM86jzTieeV2wcZPmVUR2HrM4uufeAyIFtP
	uyePZ1NNuYfOJwqVt/FcuOsY7ryOS/93AcwJt96KOAv11De2Fh4XSVOkNlylVm/rr8UiaoTId7H
	LGm8d3xHngY5nJvOftv47w8JCn2kqZ8KkkPkvjuhBhBODMB0Tq0k02/UjUghDNeVl5onPAdyKS5
	9ShiXnmbb26fTjN/kLuH2Cv2dylrbcHr49ZCAN1AjbQa5yn8V6tLcUyKVuSEVCUyQsGeq8UDndm
	jPjtH/39aCcHV+9PRbtM3bvLtX5fQ0ks5gDMuhAal6/neYf8X2SXyKJNs48WV34TXbEV2YXdn00
	kUykBNDv4rD2utBGhPfMSrz3XWf6jGZvqfKKKf/mBd4q+/ilKQaLoO3I/jGA3CWRPj+Vh8v1q6V
	0XTPzVPpfGO23ENbbPYOcrUhGK+WGfeT/2a/dsrbtNCwD37w1cehkBFyDdlkTMXs2mgI/VOBrfz
	J5A0cZmHNWN1U6HEkZwg5NF0icCqgOG+3m+GznkY6tODVRjkujdR9p/IaGueEo5pDbEekCFqEt2
	tjfNdllwAsVGgKOqKFDtNOmeXacWJC3h+D/d7IhKza9Qr9bcSxDIK3ilu+yeDfkD
X-Received: by 2002:a05:6402:4007:b0:6b5:4baf:ad96 with SMTP id 4fb4d7f45d1cf-6cb349b8511mr2818699a12.17.1797585138724;
        Fri, 18 Dec 2026 01:12:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3757851a12.31.2026.12.18.01.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net-next v5 0/4] net: dsa: FDB events and tagging after a port left its bridge
Date: Fri, 18 Dec 2026 10:12:15 +0100
Message-ID: <20261218091219.1546567-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Patch 1 drops the FDB events still queued when a port has left its
bridge, and frees the bridge only after its lockless readers are done.
Patch 2 holds the device that a queued FDB event reports to. Patch 3
grants TX forwarding offload only for a bridge that has a number, as
DSA did until the grant moved into .port_bridge_join(). Patch 4 makes
the taggers forward a marked frame on behalf of the bridge only while
the port is in a bridge that has a number; it relies on the grace
period that patch 1 adds before the bridge is freed, and on patch 3 for
the frames the bridge marks. Patches 1 and 2 change the same exit of
dsa_user_switchdev_event_work(), so they go together.

The rollback oops of patch 1 was pointed out by the hosted Sashiko
review of a DSA host FDB series, patch 2 comes from an LLM review
(Claude) of a DSA FDB change of mine, patch 3 from the hosted Sashiko
review of v4, and patch 4 from the hosted Sashiko reviews of v1 and v2
and an LLM review of v2. None of them was hit on hardware, so this
version goes to net-next, with the commits the bugs go back to named
in the messages instead of Fixes tags. Each patch was run in QEMU with
KASAN and dsa_loop given test-only FDB operations, TX forwarding
offload and the vsc73xx-8021q or dsa tagger; the numbers are in the
patches.

I used Claude (Anthropic) to help write these patches.

Changes in v5:
- Target net-next, rebased on d3b2e59b37b1. Patch 4 now sits beside
  dsa_link_local_offload_fwd_mark() in tag.h.
- Patch 3, new: dsa_port_bridge_join() grants TX forwarding offload
  only for a bridge that has a number. mv88e6xxx granted it for bridge
  number 0 when the last switch of the tree has index 31, and in a tree
  that mixes chips with and without a cross-chip port VLAN table; with
  v4 the bridge's one marked flood then reached only one port (hosted
  Sashiko review of v4, Medium, forwarded by Willem de Bruijn).
- Patch 4 (patch 3 up to v4): the message and the comment of
  dsa_xmit_fwd_offload() say again that the bridge marks frames only
  for a port whose bridge has a number.
- Not changed, and older than this series: an FDB event that the
  notifier queues while dsa_port_pre_bridge_leave() replays the
  deletions, or after it until the port is unlinked from the bridge,
  still runs while the port is in the bridge, and a deletion the replay
  misses is dropped if its work runs after the port left. With assisted
  learning an address learned on a foreign port in that window stays on
  the CPU port after the port left (in QEMU, 45 of 40000 addresses
  learned while a dsa_loop port leaves, in one boot on net-next). The
  fix is to keep the host addresses per user port and release them
  when the port leaves, which the host FDB series for net-next does.

Changes in v4:
- Patch 2: store and hold the device only for an added entry; a held
  deleted entry made unregistering a foreign bridge port wait for the
  FDB events queued ahead of it (hosted Sashiko review of v3, Medium).
- Patch 3: the message and the comment of dsa_xmit_fwd_offload() say
  what happens to frames the bridge marks when a driver grants TX
  forwarding offload for a bridge without a number, as mv88e6xxx does in
  a tree that mixes chips with and without a cross-chip port VLAN table
  (hosted Sashiko review of v3, Medium). Code unchanged.
- Not changed, and older than this series: an FDB event that the
  notifier queues while dsa_port_pre_bridge_leave() replays the
  deletions, or after it until the port is unlinked from the bridge,
  still runs while the port is in the bridge, and a deletion the replay
  misses is dropped if its work runs after the port left. With assisted
  learning an address learned on a foreign port in that window stays on
  the CPU port after the port left (in QEMU, 43 to 217 of 40000
  addresses learned while a dsa_loop port leaves, in 3 boots). DSA
  counts these events per CPU port address, and the replay is not
  ordered against them; the fix is to keep the host addresses per user
  port and release them when the port leaves, which the host FDB series
  for net-next does.
- Rebased on net 6902a2bb708c.

Changes in v3:
- Patch 1: the message says why no in-flight path can take a reference
  to the bridge, and what the grace period costs, after Paolo Abeni's
  question on v1:
  https://lore.kernel.org/all/dfe749f5-83de-4802-bcff-7517ea6b7283@redhat.com/
  Code unchanged.
- Patch 3: forward on behalf of the bridge only when it has a number;
  dsa_xmit_ll() sent a FORWARD tag for bridge 0 from a bridged port of a
  mv88e6xxx switch without a cross-chip port VLAN table (hosted Sashiko
  review of v2, High). The message names a redirect into a port of a
  bridge that has a number as a case that remains (same review,
  Medium), and an mv88e6xxx tree that mixes chips with and without that
  table, where such a marked frame now goes to one port.
- How each patch was found and the QEMU runs moved below the --- line.
- Rebased on net e9d78fc6741a.

Changes in v2:
- Patch 1: the remaining lockless readers of dp->bridge use READ_ONCE()
  (hosted Sashiko review of v1).
- Patch 2: rebased on patch 1; v1 did not apply after it in NIPA.
- Patch 3: new.

v4: https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/
v3: https://lore.kernel.org/all/20261204222045.214014-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-1-julius@bairaktaris.de/
v1 of patch 1: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/
v1 of patch 2: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

Julius Bairaktaris (4):
  net: dsa: do not run queued FDB events after the port left the bridge
  net: dsa: hold the device a queued FDB event is reported to
  net: dsa: grant TX forwarding offload only for a bridge with a number
  net: dsa: forward a marked frame only while its port is in a bridge

 include/net/dsa.h           | 10 +++++--
 net/dsa/port.c              | 57 ++++++++++++++++++++++++-------------
 net/dsa/port.h              | 26 +++++++++--------
 net/dsa/tag.h               | 18 ++++++++++--
 net/dsa/tag_8021q.c         |  2 +-
 net/dsa/tag_dsa.c           | 11 +++----
 net/dsa/tag_sja1105.c       | 19 +++++++------
 net/dsa/tag_vsc73xx_8021q.c | 10 +++----
 net/dsa/user.c              | 36 +++++++++++++++++------
 9 files changed, 124 insertions(+), 65 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

