Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309323;
	b=W/iEhAMEyAosY3N7+A2BcWxjYl9vPyeVFPujm6Ff4c4918I515Im/5LixdjoSfxfMk/S
	 N6vjtmY+Mfcg0+9fQZYmf16XB4QGQbOPhw4zd3bgs96ALoFRK9TfB3YqCQU3uLq/Ytzx7
	 rPHAO/qyh8IQ0yjNv0sNoFvrv6+qPbvPw3AAtKozQwCuVecW9/+tjTWjxf96XK6/fmIym
	 UZeBA4pUkGq2DpqINwRl03YAspefjFRFT2T6/nddASZ1csu96ksAHWBsW7liAyZ2DHIN3
	 MJXpwckKFa5swahlVrt6Z3S3+QkQE5u9bVN8IlqvvPO+z2PAcYxHBhLbbom8ZaT5Htg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309323;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q4AB2J/wy6UrpyPGYvwBXmp9MOKUW3ZBLs/ceB9zAJI=;
	b=aKGyka5+rAhVuyBsAxHGGW9p+aZ4gJL7D9yxh/1CqFgeDFNgeK6NwCXGqxBLXsHOAAcW
	 lb4uEqLaFOpe2lADvBGTJS02ZcVwJ+w5TFJ7n5K943nTF9lme74DuRmURwbDbXYYIF/4q
	 nBg7fCqFN9odErehbBXHpjunmU03UHvfO+ZlNabg17fEN5B6RH1tGNYnvH4Sb2kvMvUwv
	 A3JxSlaBY4qw7CM/gackrTchiJVV7JLhhRdpomEPasVUsbmetLtJ8Y6+eZWpgLUMu7tGd
	 jAr6LWs4A+yvzUU+gAjVRLhVriZCm9x9T0xW+o4AwCU2rI8xs9NWW0Y1XieK/cMYnbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKRXfPDU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30628606A31D;
	Tue, 15 Dec 2026 04:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKRXfPDU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797309323;
	b=n1qGJNe7bIzjxjeIblImNzkvl57yOCRnKKyaD6QnxZE/Wpd+cmsIzZOTgUbmdQD/qQD0
	 Gzfk50XPSvwP/oTPETCnF5leChOY4CGVDmk85JwNsHL2Eu2SnwakSFL1PcPiJfRWZaI1P
	 qI6tvEAvpjhE/55bH1IudwAgW9iHJdLXjQ2gj7AjHxLL47o5Lji6ft86FaL2x1WkOPIZd
	 qtq1m8F0DoNznSy0jT52tMOig4thWRZxpaMo9Dirle3tyoeqQRoSr8IYw+atdsaEZLhLS
	 fNuSIkc/KkrQs5FcayYRiGtdsS+6ueJGTnJLdZsjTW/ekb0p4SVvpkwg8rU3QTGiGHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797309323;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q4AB2J/wy6UrpyPGYvwBXmp9MOKUW3ZBLs/ceB9zAJI=;
	b=mV9PEB5rWQB9WVkfR7ysmQSOqndlYrxKE6ixQr3qBtroAAlzgM6zxbi3jvq6Q0G84LnI
	 pPq8Ne/6IoRmygzQxl89EdqNlIOuCYYZ2RbYFBTa4wS82kKCr3JSgRItox2XRPfG140Ly
	 F+0y9Ekpn8yFwMZTAEBIVhFtEPEEYS6PefGuzL5nHr0UvT9MH/LDgvfTPkHS5OC8KbemA
	 6yHVN4ieoZC312nkaakSc62KX+dYMa3fJ20kyM0ZVgwBTiUyWphT7Vv7WzkATnpOIfExt
	 fRbXGWVy3aN+QdM675v+krpMaHoo/TlM99CzljWTU8RYfr9r0g0Sf6ZBHN7zo58ZhMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B0A61F00936;
	Tue, 15 Dec 2026 04:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309323;
	bh=Q4AB2J/wy6UrpyPGYvwBXmp9MOKUW3ZBLs/ceB9zAJI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nKRXfPDUPg2EnRRqISFQlJ89S28zHx/IzuwgEsu55VlbUknjIVuT4eZqbvm4BuGnk
	 G9QxDP9/wAHoO5uPTo0AW/dU09xxlcvkXKtzRHRQWDod/bZrWisUud2O9GI+Vc1FyF
	 vPi19UNQlRvL2bJhNpbfJq6kbL8JP27ktR4GCSFmvEEVCMaW9GBVbfl9O0PbjVcuhK
	 Cy5m0S+myoWgoH/xjVqFQjGM4Dq6IPIjgmasb8v+HZw3EgbsBfzuIcio3W34mN+AkZ
	 3lfp1SygwpYS5CJpx2+WCffwKhJHQRMRZZ0DtpyniuMESQIwaOw/f4WRWBhZJCun3t
	 l8k9OaeQUOynA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1BB8B53F73;
	Tue, 15 Dec 2026 04:35:22 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 15 Dec 2026 04:35:21 +0000
Subject: [PATCH net] net: bridge: switchdev: replay all MDB deletions of a
 leaving port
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
Message-Id: <20261215-mdb-del-replay-v1-1-70a5b248b604@wizle.tech>
X-B4-Tracking: v=1; b=H4sIAIjDIGsC/yWM0QrCMBAEf6XcswcmkIr+iviQa7b2pI0laUUp/
 XcTfZxhdjfKSIpMl2ajhJdmfcYC5tBQN/h4B2soTPZoW2ON4ykIB4ycMI/+wycn5945CS0MldG
 c0Ov7d3iliIVuf5lXeaBb6lXNxGewJB+7oaoS8uQ10r5/AfFqeX+SAAAA
X-Change-ID: 20261215-mdb-del-replay-75b9f55bd6e1
To: Nikolay Aleksandrov <razor@blackwall.org>, 
 Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Florian Fainelli <f.fainelli@gmail.com>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797309321; l=2141;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=zPgVoQVfPf0PLL7cY3LxbXnNSbqo91VVkWZZdXx+Azc=;
 b=wFZ2YixuJblyopWroLW0oFfPAl4Uz7fRkW+R2/TtmZbqWbgyLtGUEmMLkq5QY1F6+yK2MWr8N
 Y0yKxKX498vBTP+bCEkU7u/bbUAYXDQDaagIpv5CvqYUCpqhAl8PPVt
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

When a port stops offloading a bridge, br_switchdev_mdb_replay()
replays the deletion of the port's MDB entries and stops at the first
one that fails. The entries after it stay with the driver, and nothing
deletes them later.

A deletion has nothing to roll back, and the caller ignores the result
of the deletion replay. Go on with the other deletions after a failure.

Tested on dsa_loop, given test-only MDB operations whose first deletion
fails, with three permanent groups on a port and the port then leaving
the bridge: before, the driver got one deletion for the port and none
for the host entries of the CPU port; with this, all three for the port
and both for the CPU port.

The change, this message and the test were written with an AI coding
assistant (Claude Opus 5.5), which also ran the test.

Fixes: 7e8c18586daf ("net: bridge: allow the switchdev replay functions to be called for deletion")
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
Split out of "net: bridge, dsa: pair the MDB additions and deletions" v2,
as Nikolay asked in its review:
https://lore.kernel.org/r/f3c31a1f-b250-47a3-94c4-370bbb49277c@blackwall.org

Unlike v2 of that series, the MDB is still not replayed with multicast
snooping disabled; that part goes back to the series.
---
 net/bridge/br_switchdev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index 10f3aea6a1f8..40465d4a800a 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -767,7 +767,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
 		err = br_switchdev_mdb_replay_one(nb, dev,
 						  SWITCHDEV_OBJ_PORT_MDB(obj),
 						  action, ctx, extack);
-		if (err == -EOPNOTSUPP)
+		/* A deletion has nothing to roll back: go on with the others */
+		if (err == -EOPNOTSUPP || !adding)
 			err = 0;
 		if (err)
 			goto out_free_mdb;

---
base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
change-id: 20261215-mdb-del-replay-75b9f55bd6e1

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


