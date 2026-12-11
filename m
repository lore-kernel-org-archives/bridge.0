Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009505;
	b=HN6LqrTvb9nrCO3fv7hGBG0Fjq+it6GYwsCQ0i7A9PdLmL7m/Ekx/ODeQ8YZ6PFvCC0o
	 GHr1iN4puVDmIAgsB0Akvg4hvlVRwlZaCFpEYvIVi59v5o2ZD0CAUYUnnKWIqH1u4vUIN
	 +JiJOmzLbzjNm+frxaHYcz5dBCzeBDXci3O7tivxFZDfbnuz5lvqAyT3SCsy55eq1gEPm
	 7K3I+eb1sipYPH938yrqTApjAlytWhAgVJtq8RFsP9aJAPPBnS8/3SPXfE09ke5kTSbvj
	 gbQm3I1k6IVIXZCaWB3jy68X/uq05GiTzhPevEQvCOsPpbnZDjdzU5g/UPtjGKlvLUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009505;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rwM1YiTzrz4hjgRUNV8r+8Meaaw1EMNZfXRkzdZq028=;
	b=3pd5wDjw/Fuxj5Y/vX9hAnoS74nMrdf+xFiQcY/2YLnSIoFoBFHlVil8OjiziEeYOQZk
	 5p2KE/PkDLB+qE+lF4Il8PrplmM5rsAWkO/IrtSw2aQYWH/zfb6L6pW189nQA23cWxWuu
	 KAsgb4xT3q28pmolVdspkNDS5AVReOs+Ndjrk8Ny+A/ItzcI11vlLRxtSv2ngrTopHGSJ
	 nEt7I2sfISRGkMTerpfYycP6o7tb79wd7444X5vCxBo3PWqg+ZQ0CClJ57aQsR+7MhhEr
	 dzL3c7XjW5hxdbg6HXNQ23pPNwOJ9iIZfFsJddGYdCE9jooo9DfDKpxG6odoRvr5aLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEgncLe8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DEA606A336;
	Fri, 11 Dec 2026 17:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEgncLe8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797009504;
	b=REjSgAv8ealpIUVrPqBbUCqre+IJ225dqOKe4tUuli19HbINH5pjXAZvOik1GdhsfH2m
	 H5XwvzeHoBq+M030uENa+PymDmhl8OXC/yZZW2iYkufFFKKkkmWQiFRg+RLXvPN25d9Dq
	 mYyo5pQQnAVhP+/kwss5sqUKWdv4tdiwuvI5mCpulkTpKKl3iyBgKOlxCzt3nIc9PlGet
	 SX6ZPEf1qzBGxyEqNYSFEhaI3jZribvZGmnP6Eun+t6vi9Cvrqe9XTloCQsyQPu49GJAi
	 j94OV3WDNl7tNaAW2drwy0KYtnjmbAdK05R4Wlrt5XI39o0CWZNdHoAdMohDcwS/wSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009504;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rwM1YiTzrz4hjgRUNV8r+8Meaaw1EMNZfXRkzdZq028=;
	b=z1TYLvmycYcfReQkv6wax+sFyXHv5GfGTYyH0J90BzIVN6n6TFA+aHGyqyqACLZ1RgjJ
	 a2AZ2lEvvB9dGojR67o1rlU5iDCy4Monf2v1Yl9x/dxu02KQ/hW9bXP80YMH5+4t0Dxw5
	 3smIwC+OdLbit78VLV2/JsMGz/ah8PB0WeDLLFfVF42mkdaVK++POoRnBc8bJgve6uU5n
	 gd8ChDgBvSxAjHXGRhX2cFBfOjl85kC3Zi/jIrp3jNt5cgVCTlHR1B75izclAytlpa3sr
	 W7vfv5eKs1YFBfunzIDYIx2SZcYBrWimHawkkvCwrJykON2UaB7yLeTMsxyG0ksXeww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4A541F01566;
	Fri, 11 Dec 2026 17:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009504;
	bh=rwM1YiTzrz4hjgRUNV8r+8Meaaw1EMNZfXRkzdZq028=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XEgncLe8P3+/jEX92NkgYbHA7mrb8srNwdrDqDpRlVq3mgrxR1edHX8iS56SebJ8F
	 j41g1GsZcd0zULzENt/xtK5IsM5v3SjLGu89U8XNt3qGDqT4PI+rQY8SykUKHAZ0vn
	 9LNyJGQF3FT5QmgKWZfeamhewN+71xZiutTfv76f0reOSF/7pBrfVwRp86HKlLc61g
	 HH2fCsjXXiq1jTbCfuIal4CWEOl7TmLYGpfmONv/sI/fYOZRwtWr54O89fw+AbYYsV
	 Qd9V3N2fiWqQb098wFnCoaflhSV88/DsQbc6bnzOi/FYuLAzhbWQ9g/SheozVBllS7
	 Im2qNt1B1wzSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D8175294B;
	Fri, 11 Dec 2026 17:18:23 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Fri, 11 Dec 2026 17:18:22 +0000
Subject: [PATCH net-next v2 2/3] net: bridge: switchdev: replay the whole
 MDB of a port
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
Message-Id: <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
References: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
In-Reply-To: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797009502; l=1643;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=w11uDYMF8olUsdhG87ErvbteFy+/9kb5De1dqktaktQ=;
 b=1nCTu+drST8RJtI6NkGPzTEczoT17cOYefJMfIbgH1gp2Tv7JGhYQTucRiAqB4vxyNHaHco4u
 HRDFbKuiQJyC4eZVw0/VB+8GLaLIHlA/2yVIv4d5vrasEU4glHLFJZD
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

The replay of the MDB of a port that starts or stops offloading the
bridge does not run while multicast snooping is disabled, and the replay
of the deletions stops at the first one that fails. Disabling snooping
deletes the port groups that are not permanent, but leaves the permanent
ones and the host joins in switchdev, and a host leave later reaches all
ports of the bridge. So a port that joins with snooping disabled misses
additions, and a port that leaves keeps entries that its driver was
given.

Replay the MDB also with snooping disabled. There is nothing to roll
back on a deletion, so go on past the ones that fail.

Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 net/bridge/br_switchdev.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index 908f11c98a36..b9f653173a02 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -715,9 +715,6 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
 
 	br = netdev_priv(br_dev);
 
-	if (!br_opt_get(br, BROPT_MULTICAST_ENABLED))
-		return 0;
-
 	if (adding)
 		action = SWITCHDEV_PORT_OBJ_ADD;
 	else
@@ -767,7 +764,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
 		err = br_switchdev_mdb_replay_one(nb, dev,
 						  SWITCHDEV_OBJ_PORT_MDB(obj),
 						  action, ctx, extack);
-		if (err == -EOPNOTSUPP)
+		/* A deletion has nothing to roll back, so go on with the others */
+		if (err == -EOPNOTSUPP || !adding)
 			err = 0;
 		if (err)
 			goto out_free_mdb;

-- 
2.39.5


