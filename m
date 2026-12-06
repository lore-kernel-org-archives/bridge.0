Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549082;
	b=eaJgI6Ph//NwOYuWjEAm4PgobbBxKJlTwX4dBXRIuMRosxFnLEILgFr2k5XOWTSO3rMn
	 r18XiV+PUR3PgOa7ggR3u3ArbGMHXu3f5IoQEu51FmmxxRcD7Psws4lWVxdha89662EO8
	 QWi1ajSAxSvsKUS4rYrPcIGOO09fOtDB6M0X5Zx5jn7QAQAzq/m4x2gAOtuS+ysKpU/OS
	 3NDaVo9FeKxoR9KCjQmP2WsC0fpumHfz14vdgXxd8NiOIGUth8ZDDxT1TqMVR4GSah1Ax
	 389yX6yDvBUjMB9QuW0rcy/VuXEW6yfKsAyWvXmIj8FM4Lh0a+WqIzFj48I2CNmBTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/45FbYQJP/HqpI21SJsExkojJEqeRqSIZrrW1WqpsWY=;
	b=O2hTRwm1VaA89yTEeK8NXVWrp4TDVfX7uCzFb+fVVbCXWyMjhZkgf4c7YBojcjpz0UkL
	 k/p8yV5L0Z/148vXnW+zEceWhqYkWqFkgvEN0KSklIrhSyrU4e/GueE1a14JmcrHPLNNW
	 FSxkbti2ekqFOuDNoJHFwKkReDDkBpIdyRp9PzuGjMCKIbS0CUXjhK4rExDubh3jJoWic
	 J+zs7m1qJeliwnDy1LTb5gIexGvVszBOYyu/aQfQ2Lqvf+QbgEjyK2dsCfdvLcxgsyFpH
	 /eNsL9oNEPmWRyjN1TKBZY2Kplt0BXcNQEU5v/pF/tJzc91eESZyVb+6aT0q4nEXpOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U1O3butP;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00986606A33B
	for <bridge@lists.linux.dev>; Sun,  6 Dec 2026 09:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00986606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U1O3butP
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5545be0390so92306366b.2
        for <bridge@lists.linux.dev>; Sun, 06 Dec 2026 01:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549080; x=1797153880; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/45FbYQJP/HqpI21SJsExkojJEqeRqSIZrrW1WqpsWY=;
        b=U1O3butPwugxFF3Xb+cwTykpy7zvSAoRR44BM3wRQcjUEfF04JYj2yvRMGYknLz6Ju
         Z3hEbmv8zkcBkt2ONXjfKZZb8ibCs1+DZz54A43rR94+8nIhfGYsxyu6aWBIbOIeBMwj
         V8JlDKtvDo7pb9+NJESNsjfYO/kT34K6JQ2LzRzz7/JIAmaVQEgXsPlV2+TXw3T9cwXZ
         tH8/SD4B/nWmcgvTSNUcTbl0FBJPQywLhSjZz5UAq6DRF3O4u/ii3c3UtANFEgUhGpbJ
         VMMh4PkaR2D51v/l8gCh1rcOWr8SLI6s6iP1gnlX2bzdDC8ManBUt3Un8sOkJBTJDR9Y
         XHfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549080; x=1797153880;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/45FbYQJP/HqpI21SJsExkojJEqeRqSIZrrW1WqpsWY=;
        b=fIWHkrIi1MZJr9BfxiD2JcIcJeByAbqSBeMmy6vSAU0mEQrUFEaTpPZOJ4a9pSYIKV
         P5CpKBcAHhIaasqpC+5IgCzywxQwuYuNreX1PsHV2TBvmMFnl4i8eF/lh+Wom9c88JiL
         aJJ+qjLKlPpvqNbdGiEy6z+GBlDQs8uwZIw53RlKXwqcqz/tx8XgAXJtb+Zj3AmhAPfk
         Eh2UgGYC0nxMyLV3/t03JubuBw8eBtmWr5VwUuTB69GIy8aOuECKC+MVEo0fH6wEf2ts
         /apEUJjyIg+CDVSN/lbcTkeg51R7fCZGEJe2VUrojaG17z8KZJcVs0p2ubyAbAbwzLAp
         q3vA==
X-Forwarded-Encrypted: i=1; AL+hErFidYLRIfDMsdMHoq66oB4Y5UkRXY8kwN9Qc/itPr8C5p13BmfsrHpxSC3sAhsB2mTApcJ2bVg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEfNQBm8hgx/E6lMnhCcW4Lvn0faciPowJrCfje2zqgaQPtgvTP
	3qN2xcR3ZBV0mhpGlWVq8ocmqalIfNAIGX2QrHyvTulJu80yD0SRD5Wfm8N7d0vWNA==
X-Gm-Gg: AZFdTZdDZvm5RSuGl61bu5xHLbt9m8GO16phuE6EZiW3m+JbcogIIIKtMDFWhqIWCRG
	t+RPP3wTD8zIkJEF+f6Isc1nkqppMOcOFt9pPOAXTqR6Qwh0QYUIxi/KuH5vOPqZbSIdLSObl1K
	cYrMQ6t9as656FEmapaeWBOH/WAeM4Lp9tWJl4m+eX641zHcVAlKwsFtyJOCsvcATKyvgm/0RNg
	0ou+R7nHHysF37WGPE6KNlQ1vh+wWP0SIBGLsKnvOQiIbPWMOSMNaRbZnIPV++0CXuqcEX1ti0/
	7ip1I3xQhBGDj9/kNb8AR/448PhVOSYkNV5jRF4Rrg2BN4wQj89VHVifdXxA27svUafmRg1qkiR
	RDXB189FJCVX6vcICrdH4V9MQBK+UqzNTuTCIq4a0P9PauavSFIvDzjpCrbss1xZNFBMNDOrjPj
	HDHnkbWTDIcBrNhtYWznPAK0ZA2VqEbFFsW4T0lHohgpAkj/A1cgicGmC3UWEsULjMIenf8KRhp
	NIQ0ZuT6OzjGEhAL4Gt43YS1vLyJiTZjXO88MuEtkEQ/j4yw3LWDrBLiuoIbab0wMyx/ocVjcVP
	/p+v6pRzr5TeW/Qb673/Kf4fecowNjI59Gj6qE9ics9goIFqvqoV0weXD+pn7YTxL2dVurHlgeS
	z9IHwIpAVYKf5MQ8nM/6B3NgI+CojlPbOSu9MDzk/8WDlU0Gn+Ws5f1jtDW1Zklr91XhE/lfjQR
	+cOvLobMqXffJGgwSNqgq25KbYWOIcPtf7161wwa6j3kdnPKvAUbyXLZOQKG19Sg9RtmXYfUiWl
	APZrGIlPgBPhZ3d3fIbBjkA/HeEUq7fYSytCzZax8OzbKlbCYNnGBnvSfFXsDCAx6SANBopub9E
	5iJHYF5YoG3eUuyQ6SDuEfLoREjWFAMupcEhn0EPclE=
X-Received: by 2002:a17:907:60c9:b0:c52:5afc:7baf with SMTP id a640c23a62f3a-c5261a39498mr414684366b.7.1796549080334;
        Sun, 06 Dec 2026 01:24:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5546d69674sm75055666b.26.2026.12.06.01.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:24:39 -0800 (PST)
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
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net v4 0/3] net: dsa: FDB events and tagging after a port left its bridge
Date: Sun,  6 Dec 2026 10:24:35 +0100
Message-ID: <20261206092438.95580-1-julius@bairaktaris.de>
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
makes the taggers forward a marked frame on behalf of the bridge only
while the port is in a bridge that has a number; it relies on the grace
period that patch 1 adds before the bridge is freed. Patches 1 and 2
change the same exit of dsa_user_switchdev_event_work(), so they go
together.

The rollback oops of patch 1 was pointed out by the hosted Sashiko
review of a DSA host FDB series, patch 2 comes from an LLM review
(Claude) of a DSA FDB change of mine, and patch 3 from the hosted
Sashiko reviews of v1 and v2 and an LLM review of v2. Each patch was
run in QEMU with KASAN and dsa_loop given test-only FDB operations, TX
forwarding offload and the vsc73xx-8021q or dsa tagger; the numbers
are in the patches.

I used Claude (Anthropic) to help write these patches.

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

v3: https://lore.kernel.org/all/20261204222045.214014-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-1-julius@bairaktaris.de/
v1 of patch 1: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/
v1 of patch 2: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

Julius Bairaktaris (3):
  net: dsa: do not run queued FDB events after the port left the bridge
  net: dsa: hold the device a queued FDB event is reported to
  net: dsa: forward a marked frame only while its port is in a bridge

 include/net/dsa.h           | 10 +++++---
 net/dsa/port.c              | 50 ++++++++++++++++++++++++-------------
 net/dsa/port.h              | 26 ++++++++++---------
 net/dsa/tag.h               | 20 +++++++++++++--
 net/dsa/tag_8021q.c         |  2 +-
 net/dsa/tag_dsa.c           | 11 ++++----
 net/dsa/tag_sja1105.c       | 19 +++++++-------
 net/dsa/tag_vsc73xx_8021q.c | 10 +++-----
 net/dsa/user.c              | 36 ++++++++++++++++++++------
 9 files changed, 121 insertions(+), 63 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

