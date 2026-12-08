Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760973;
	b=ToiOZmoAwGi2eMDIjWF5khIU37FgwO6Ng2M42dENET10mMDDrf0dD9k4zdd0UJ6mOlTb
	 6GNu4LvzOU4mK4iuoPjVmRaR33UWsV3QUlMkQM1ZNNSd0X3SvshT53LH6yqGNbmOFY8N2
	 JHh2BsGuF0YzWoUcgy+bfJaU5pS7eL3h3VThmb08jbfhTFlSr8hacuoKyObqz5uHj1yKH
	 V6Wacn7ubNr2esPdMSKn+srtvwEOT1WU28prXVr1levSavKEbNTA907painrG16z1wmLJ
	 B0NZS6A7+69IwtbfkDwlOXJ6RaN/lqCZbI5tDNPf45hPk2CBOQFKqUvuuWiT+N6gU1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760973;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XpLqPl9Eqi3WMB5Nb2p882A34fNqjPwde8sBUOx2J40=;
	b=X0UrGvPm2S9/8o5BH4mwluKUgCT6/IwDtZgBuHt2Ok7cFTcT9p5hHyTs5ZWlq7y0pJYW
	 5qSraX1Kw2JTuqikRaGa9OgOAgIZuo/lljVGwM3sJpCVTHFnhZov3swEUjEO0uxzFfDwP
	 OASeQNK6p90x6sjK8Hi5OosNLukdnvY8E2NSbVpPQBHcHk9TVIOBVgLwL0VmT/sCTL3R+
	 Roj5HTOd03xYS4umnwdWM4GBQq1SwvbFQEWNPhGdFZpboMppTjngGZiQMgV8MD7xUQx8Y
	 gai0qjh+e/pFWZM1KkzPxz84mM4cAVo96M11bDlbXr37jyJdjd5cdn+u6PIgqrwOfhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g6+dd/E5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E81606A68E;
	Tue,  8 Dec 2026 20:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6+dd/E5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796760973;
	b=XRUs0ZJ6+qD7VSg1sHDQc6xeXtJkuBBFW8t6QsF3WiS5fnA0qhfpxlhSs5XSnX5CKkK0
	 Onthk1ld66cxCy33BbAkSdoglnx/P93AdzBqLlQD4wH5o+kXmIaTXIAcIBxTz1wHQMJkP
	 MS/vglfTCpBrAquzjXwBUyeDoXrx6rDrBluvf2kODmkLRnnIHqV3PrSWodZlC8Tnmh7Rx
	 ihNjXu1PqinxpOi9o6/SiY/QPDgcT7ANfFle7GKxs6D+t6ALuTH36uwpmUyVsnH/MCLXF
	 ZKhHZcGpNK8TqA8GZwimxnF0ezPS6GivRmwIaMv1KYH/ND77fNgqjcPstp9s/KWhhYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796760973;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XpLqPl9Eqi3WMB5Nb2p882A34fNqjPwde8sBUOx2J40=;
	b=s3MNFhwV+t+F79cgFDoWjC/7FHyoNsfUZ1At+zYlX2f9Mj2vvZEi891P58wLEqK4yloI
	 nUXzBkBmgjnVpcxd04OxkpSwibf/bs6Qspx79zGaXM0r7tBK4WYAYn7p/kIhta2sKNgw7
	 PqyPSfzIYSEt72546vfE7C0Annj7aJ4vtxDijyh+1IZloK5qRWxUwxF/7zDCWRHhj2Yk0
	 p/REbR7axmXV1+P+693GMCla2Cm3sVpbLbAZmgy5A7fV4ZpYvfGj5XZeTrA2YsvPrhhD/
	 qVEfCzPQGcM8yibYsu5+DqL7u45Ah6aiiJMNCe5FnXD3ImAH97a8SGrhHwNhrlgS3pA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC7561F00A04;
	Tue,  8 Dec 2026 20:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760973;
	bh=XpLqPl9Eqi3WMB5Nb2p882A34fNqjPwde8sBUOx2J40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g6+dd/E5lFaOeCbNSldY5PK6jYHaJmOhdkyQB+0cVBvlpjwCkGg/YUv3tzaiy7z6v
	 BquBUHlPOXSACUlwG3wOEYof4zn4MOYrRwFEOY/QWA4HtYgiJCYf7GFvcUJqFqDtHI
	 g94iadDfQGUbjd/Uc0Zxt+7Qv9zr/ketZdXvYooDzbTymWO35TDre/u2hYHKA08cW2
	 WHruKwkdqic2cwvKvxR2jDmttGVYCFSvnBHCApRkn8E/D3ZmBOgfzlI2No5mD4zBLG
	 dlDprHbWb+6/CgLZyNRJVphSPNj5gcdGWJriX0/0pTU7DOVgbac02TC8yx5ryS74ZZ
	 cDAF9LTRsT1wg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53EEA51537;
	Tue,  8 Dec 2026 20:16:11 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 08 Dec 2026 20:16:09 +0000
Subject: [PATCH net-next 2/4] net: bridge: switchdev: replay the whole MDB
 of a port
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
Message-Id: <20261208-mdb-pair-v1-2-eb19e70f21de@wizle.tech>
References: <20261208-mdb-pair-v1-0-eb19e70f21de@wizle.tech>
In-Reply-To: <20261208-mdb-pair-v1-0-eb19e70f21de@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796760969; l=1637;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=u699dyAbY4cTt/oheCpps7hJDVDsz0SGNaAkOMABaYc=;
 b=ENUgW447jGMs7XHOb+n6qW8myeCqwP5zYNSk9gWgP+cUWKEIsoWMhUw8XSiJb1NL3kessA2ao
 95CxMqAq7xDBgxj/11bX9wdxrjZUveG3jDqncB3tAhV7OJLZcFYPvj+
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
index 908f11c98..b9f653173 100644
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


