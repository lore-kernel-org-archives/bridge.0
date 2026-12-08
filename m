Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760972;
	b=lvGPW5MaDjR1EUHsd0cwr1LSkupnQFK3Tr1DeBLdX4FOGJjxNVNq7mKaquEvnsQAdtZn
	 IB7JA5BRU9Yra6HfwxACyMI+QtiwyWLuyS1zbdTL3S9CWlfZjUHi5NvULLi2/Qn/GiECV
	 3ozfBSTIIuXFrFjxVrurDFixB7V0x1gfJypW1MDV39HTX/9uBtnXu5PJdUlRjgqTvJ7vk
	 S149tscqF28wpZoiKQ+tkbOR6aJteuPy7xQC3RyCcNn6lZJgSbH2HKOkd8HriLdBm1BGQ
	 IbpEZdMpv7rIxYRaCz2qDM00bx2dRB4ZEdipJuhEJJtWw9JrfOsymKF/s4YR+pE7rOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760972;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R8KXDf/g+yOBsED+nkW2duH3nhGzS7QKoxe3yhZ5JWA=;
	b=exczVAiNtrSfDIf6bg1i6qgsFCoRKr64Fj4IyC7PMbPqLGrVuBFktiWw6+B9nkjezMhn
	 HvIOYRYZMj9/b4kewYfbu+tMvGWZqwiQiKfiferxWJ/9OlCcZBW9SjTzGF81wQ8blSK2F
	 BIJ6ZghXhOvmcycoNH6Jxc/PG2BeLJigVJGbMgdKeJjBVID/R1G0NwzJRIkOzSeQ+EXJS
	 EPaqaono8vW7UwEWtjpT52Sc3hPn6M/nZPV9WZoyVx+kZ5okw/oCFYFkFWyAmvNdeIRvi
	 UZQdg0CaTYE5NaPkm4PVC1jBy14mB1D3YE1UnPgMZrJ19Y0F5Sk9UQXeHiTGGR0in9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a95aFriV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49CF606A335;
	Tue,  8 Dec 2026 20:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a95aFriV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796760972;
	b=EpQQ1sizPDriHjOORMuyTry6vwdSxpD8fQklqUrDoXzBtl1lLM9/QCcoVkUj+vktEKwP
	 IpqHJf1t8Kk6MFP+uzrE/72hwxQku9Va0pdc1EQd/07OV48oFwQTVdCwYfn8WamXUPYgG
	 6u7ZKIJjPckWr2wuv90tuAu2cOnfivPQiyDphLtJ62pS7lfpAW86yJpEfAk8QLlmi3VES
	 8p32xX8qqNE5L6zfilAVStsiYKE9Eb6fkbCGMA86fs3cJ4DA3A1n4b92dFe0Y+QVlEKTw
	 XtPUNsT/VGmTJGhTImlRDlzo4xV7q7uHofHidECq1kHTKYGHyZ9k2dRwAKlvt+90kaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796760972;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R8KXDf/g+yOBsED+nkW2duH3nhGzS7QKoxe3yhZ5JWA=;
	b=Cv1hFnlk6UnKwrmIfBXvBcCmxMwm3yxCeHUM/64K/UetklDlPA2/lt6/vu0gGdRCs0Ya
	 xzIx2JjwE4w7wYxAeR9+Fr1iQLdm/S9YMJ4wR0OJODXpCxp+mq9ZkyK1Es34ZKzZ0RGLK
	 JSGULViOEyigoZ/zcMgFugteLme7DHJHArVsnNC+uST0RRF0/jOQtOn/j4kxs1WZgrWqC
	 52DpZWQNQRY/r47nC2nrdP+BFc9F2g7X44IxOuS5FtWWp73PuzRB0Im9I42THXgv4LwRH
	 K3U8mXSsgR6LYl2hb8xhVVuAuncozyDUWd887OCasv9NrpJvtXCaQOIO+vH/J8+99Ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 060171F00A06;
	Tue,  8 Dec 2026 20:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760972;
	bh=R8KXDf/g+yOBsED+nkW2duH3nhGzS7QKoxe3yhZ5JWA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a95aFriVQ4jxF2KhZTpRhJNIoRarumCyojtnsaT1Yn6oWVLsdpEI1DFmjtiayqIPM
	 shZj8mlJVh3XN9EzlnVgPLHe9LGs7jujxdiI3RSxKp02WpU401yn8ETMUT4m7un8Cz
	 A92K2QbCmI3t4MHFV1PQB114Pb6oDGwcPmgNV83KeXWhs1v4o0ul2IvlfzSDyxENiu
	 D8g7xMK5xL/H1Q/y97HwwKah03Gpkf7CI/jjv0WvdpZhvvRCR7EyqNDMAkwn2M+U3U
	 5da/enBK/klD8gy0XPvHwTYtr4rFlOjPMmDqyfJQg4gMJCsnqIKPHyC09Q8pJE5zOh
	 thDmhtMBw13pA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80ED75153B;
	Tue,  8 Dec 2026 20:16:11 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 08 Dec 2026 20:16:10 +0000
Subject: [PATCH net-next 3/4] net: bridge: switchdev: process deferred
 events before deletion replay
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
Message-Id: <20261208-mdb-pair-v1-3-eb19e70f21de@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796760969; l=2311;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=sRDxAuODMf2AY1kn9QSVzDJ3eaRtGVfWX+uQsI344QQ=;
 b=83KTvbyTSpGKZgCWl7Swtp1dKFzU4ARZ6VAY0bdJzlGTX1T5M+3t4OhYhYTmTzMN/R6yHO5rx
 m9PZgh7aD3MB2aNLo/UOmIbNVz8gBid0gW243fuiGpDL5jugedGEMxD
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

When a port stops offloading the bridge, the bridge replays to it the
deletions of the FDB, MDB and VLAN objects, and only then processes the
deferred switchdev events. An MDB addition still in the queue then
reaches the port after its deletion, and the port keeps the entry. This
can happen when the port leaves a LAG that stays in the bridge; when it
leaves the bridge itself, del_nbp() has processed the queue already.

Process the deferred events before the deletions. The replays do not
queue any themselves.

Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 net/bridge/br_switchdev.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index b9f653173..5d40d9386 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -819,21 +819,22 @@ static void nbp_switchdev_unsync_objs(struct net_bridge_port *p,
 	struct net_device *br_dev = p->br->dev;
 	struct net_device *dev = p->dev;
 
+	/* Make sure that the device leaving this bridge has seen all
+	 * relevant events before it is disassociated, and before the
+	 * deletions below, which a pending addition must not follow. In
+	 * the normal case, when the device is directly attached to the
+	 * bridge, this is covered by del_nbp(). If the association was
+	 * indirect however, e.g. via a team or bond, and the device is
+	 * leaving that intermediate device, then the bridge port remains
+	 * in place.
+	 */
+	switchdev_deferred_process();
+
 	br_switchdev_fdb_replay(br_dev, ctx, false, atomic_nb);
 
 	br_switchdev_mdb_replay(br_dev, dev, ctx, false, blocking_nb, NULL);
 
 	br_switchdev_vlan_replay(br_dev, ctx, false, blocking_nb, NULL);
-
-	/* Make sure that the device leaving this bridge has seen all
-	 * relevant events before it is disassociated. In the normal
-	 * case, when the device is directly attached to the bridge,
-	 * this is covered by del_nbp(). If the association was indirect
-	 * however, e.g. via a team or bond, and the device is leaving
-	 * that intermediate device, then the bridge port remains in
-	 * place.
-	 */
-	switchdev_deferred_process();
 }
 
 /* Let the bridge know that this port is offloaded, so that it can assign a

-- 
2.39.5


