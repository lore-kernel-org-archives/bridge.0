Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422847;
	b=EFziwt9+QVvFZ03FtUncQtEmIskC67DVFy2VUsrVs5HGoYKUsi91IAantbQvTzZ3WBzt
	 IeDDFHyWPI0kAIX7UZh85VX0vdYDpjNU+rVdFz3fTntWVzFH7+tYpC4twRYJsjS8u/vQ+
	 oEdH5PVWSb97dbHAlSofNx3hukez99Pm8OE0nHMPD8K49vQckk7pTRlIawiG8Af7uJ9pW
	 zZs62Uhl0RZDI6jPuLit4eafuAVF+/xng4NQoVVjDGfkHxN80szYHGagdI7Bt8svGEBP5
	 zRhJcC8CjPHCNSM/eeoCSynPY3qzrCSMZu/V1BSeqQaroyBdpPceFPSKO6F2kk5x/DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qDKO39aswlsETc3dOCVWJjVruImEoy98LipIgpTzYIo=;
	b=o5L4CtD886qk40SmB3oEyidzvhmHdQT0XbVtd+z/tRGVwHQK/6WcAPcOMV2CmCotuvBz
	 YddBtmm2MZ9Jne+kziov7Iu5ZfnxhYs1HxJAYCogw9kxHvTrpGKCeUyPUDPsY5W099qPu
	 LfUmYYyxUSRIGpiWtv2WhXvnfqLAbOIoBeTFLVcGgZwpy/TN/JxVwz2dXp+VOKyGIFutY
	 wmyJ9IL9bqj3ELpRMtbNd2DnpM/O2hQCI9KzAEwZ4x3byZyvzTJAP/J+s912NvHBrEzY2
	 2qFBG/0/rnivzBnWtPlaon1ytVBKStmFuXroM03kxfNt0nzPayZajPTmItjNMNUFFxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pda10be6;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B175F606A32C
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 22:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B175F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pda10be6
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5235be7be9so228274466b.2
        for <bridge@lists.linux.dev>; Fri, 04 Dec 2026 14:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796422845; x=1797027645; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qDKO39aswlsETc3dOCVWJjVruImEoy98LipIgpTzYIo=;
        b=pda10be6A+HwEz7cLdHVzeyNcLmY6TKpFT5H5C2518Ylv2rN3geguvEKU3EVtAnK+Q
         4KZHWDPHvMuPRYS/v1dUDxaMinke+NPymFWKu3Bw9LME/NlqWfvwmX7MDwjJ2IdFDEkm
         VOoEaJ2bfoI5wO28M2sJ3KHrsy446/afblsV1AnZL0cXUAbcZkqB3WpOCs+w7SbCV/QK
         yIk1Ys1bozy3fZQ2qRCcGW0s8mPTwGzlZcdEO0v6qg6ppJRTKrhOUG+6yr7P+r7CmM7b
         K0jWkX9j5EFrOIBv7YwZQFEnGP1FQMd39m+G9CQxZSCjNf4uEKGxTFQMjZv2VG9AS7Vc
         RBiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422845; x=1797027645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qDKO39aswlsETc3dOCVWJjVruImEoy98LipIgpTzYIo=;
        b=kDEemaHxVBOKCfFPEAr4mqlwOji6a7R4BrYxpmbNyM052E+RHPIxVvtLvNM78e9Ef7
         XscUZ44sQuWCn39EHBdiZqtpHScumR+JFFcx9ZdyFwCxlF51atBUrlMPiIij85A+p0+k
         1CCh2O/BW4MtzIbzX4zs3uSCHK2YJ+ZA5MenSgh24i2eEHL1nVVMQ0B+IpJHyhnnx+SM
         rddKaL5U55lxSCiU8jZCV6y8sgb5uUVMH3s4599IQMUhh0fdgS1SwNBHUdY5ymAd9jpq
         g7dsDNxU8z6zQSm4IYbMyO6rxmyDJkLxCTLZkNEZ7msBB1as2GUyVdY730bOmQeOCWvs
         KK0w==
X-Forwarded-Encrypted: i=1; AL+hErFbh47emCh34gKCYypcjmJG89DU1sP+QSL4IBb7kQ8KFj+/76xqdQ/zcurwR9HHaFEFwsRhqGw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+3jLGoRAGHdJ8ojUgTydqhPLMMxBQhVdNmI0QmmALh1aR6F2mc
	8E0FxylifNrVr3gIIs0+piCvbc8dxFmKFFD7JeJMoDRX9kJuuNGPWesuBx+s6RcsvA==
X-Gm-Gg: AZFdTZc6O8a9GWKiwGdhgLlQcJS5o4mf+HJTTGh/sWEICnxpRdXuBTnXxsQYxznj+VW
	5Dnjz+mMqBG+iv7PUS1vE+kNScJVux+ttlFyRNV14v1EoW6hLJAYoqypBRmGxcLt1L82D0I05eD
	z2pB6OwKHfiObcyZrSe7TuAvnG202+94AD02Qo/qwgfQoSEfEUKtzZq0T1JRrnh+sG/ozpiVnp9
	amc81BewCZSeHRLIvpwLGqlPKmhJ4+PQm2xYE4DnXVXEoZcw5MBDIVtIYN8ZVAOA24G63ibcD9n
	UDGLSNRZUyWG8am93zkYLpraWifkv28GrYInmuB9YcsNsdsOdjvuG5kyDYT0fwG3wtz0ufRNjdV
	mow8RVy3DQC4YdlL9hTu+SWoyr2pVgJiiN79F0ZqDzt5Q5DCZOFs++glsaiy2m8qBPHhyIunIOn
	Yahv4pNR/uCqYgWmp8Ck2ai8qDIwETGu3nQ8/T7s6MgzsETXxY0qwToyIjMnBfqi3syLia2zRGg
	xAcjLOAyekBv2VtKpzY5U62D+kMfwpSLimgaPZ85UH2WX2ZBcdvRkKe0+8YWJRz9sQBrkWWvq2D
	UtCfkqGJQRZ5xqrmPI2uSeMWfieZ3jNTXA2wvfsfJCjybF5s3F3zWemmKvC8L6ttiVrAWqhjDyi
	6wGSrQ6oOepbEr/3QBQh0bWXhVFCr5hy+CfISgOPGD5U+HAeqcRkk1sUVyBnYt+VyjBWNLg83Zq
	npvQH7XUUcREWSYKt9+N3N9U237JdIJ6o+KwEnH2GniBM52T+4L/XPAdXPpRHhxqAhq88IheedP
	WMaLB4PxU2/MOfV9/pfTGj8HSPTs19RDAGsyS7q1Ou/Ri1s6OcYIFiK3mP5e8HIlcU1v64sBRpt
	1OGE1Mpxl5BupuupbPnkYn4HxklH/2sTTytoS/7XZnablmkUpNbR9KeKvuEtSgU=
X-Received: by 2002:a17:907:73c6:b0:c40:80eb:c543 with SMTP id a640c23a62f3a-c5261eca96fmr230080366b.4.1796422845063;
        Fri, 04 Dec 2026 14:20:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffac1sm170779166b.52.2026.12.04.14.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:20:44 -0800 (PST)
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
Subject: [PATCH net v3 0/3] net: dsa: FDB events and tagging after a port left its bridge
Date: Fri,  4 Dec 2026 23:20:42 +0100
Message-ID: <20261204222045.214014-1-julius@bairaktaris.de>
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
 net/dsa/tag.h               | 18 +++++++++++--
 net/dsa/tag_8021q.c         |  2 +-
 net/dsa/tag_dsa.c           | 11 ++++----
 net/dsa/tag_sja1105.c       | 19 +++++++-------
 net/dsa/tag_vsc73xx_8021q.c | 10 +++-----
 net/dsa/user.c              | 31 +++++++++++++++++------
 9 files changed, 115 insertions(+), 62 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

