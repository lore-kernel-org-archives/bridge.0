Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037316;
	b=J1QmWPznAb+F5/6Ns88AF54ZIhqF1A67uglDdP08YOfBkZxQ4SfWMXesdb/AkdN3/BLq
	 aCP2MTzu18q+c5FhRwHOg5CHUDaGJuTZLvDx1B5x1BON8qzvAKFKKRn7652kLRWgQGz7r
	 qDpFTJ6W82OdwuKGN8SW6+iUWMxd1+lQRHr/k5n2NeAai9N9Ga7RaczKyQ/Tw4J7QZswE
	 o1YvtmoYGQt2yhgh5ZT/Pe3QChTscHMnbIPeabYl+IC/Oardvez9uhmFSn+HXfy6Q/N5y
	 +DmHWCCDJEnfB+0N+vLA6VRlniH3a5AScKBfmtoUBMFqrBZ7UTJC44my8w51s2VFGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN7lOyNRcQVkA37RbKz6UcWJ84Zn5sbQNGWI8smD5sg=;
	b=q0wyb5LmWrrYfMsUbrC651guSLyo+JUF0aCZsqDZ/8IAN4lsc6s+c1sDXvgByuC+D7rJ
	 ETcJKEKlX+iHKYBMJO+1msmrFe9vbkSD4ImwxxwXG6EbfIec2biRyE58ViUrw0+6A93v4
	 cg+ONHc3+QdoTC8RnuFYdthGOFUp6fTKySXUx616aSYVTQeLROkO3TqTOj954ZanEt0o9
	 Hr7zCN8eQpX9AZP6VFfJbvNWkkD7aQFH1vR/lYzulptithev8l1yYB3afTVzPdYqltKQI
	 sWZsduK+P8ufnal2HJgGdk+Wmk7TYEZC0w+sm99wHnOPWBfLPSFAXaYVEIameQDzkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IadImHlI;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D40C606A325
	for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 01:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D40C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IadImHlI
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1152401c88.0
        for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 17:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037315; x=1797642115; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN7lOyNRcQVkA37RbKz6UcWJ84Zn5sbQNGWI8smD5sg=;
        b=IadImHlIipt3n6ySGAxmfip9bAmYzALuBTRKqJc1+8XYIE+AWwWzZz7p3O2Z3azRQj
         BoTBRPG7s7hBbrOAKEFQXbLTyyiOR4D3g/KxvGhwz/mXKwHCN6aFSOdVkDOpl889uUDO
         /4rOvaaMo/Ajvfk5OL6qmQyoHcyETnNJn44poVo7Ja3QqoeuBt01TJ8ESExn5+Y1hskv
         QtjikGPmdopFI70rCcysoIElYDiPdEln0cqGxmVFHDrIPoMC5bP9hsTe3waSPOATiiZi
         f/mQAJKrLFAJui+48QaxRzHzMXnP+bkJqWU/xEj3rzrCs7HuOrbkTPh5TUqSIxPSJ9Nv
         fy1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037315; x=1797642115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN7lOyNRcQVkA37RbKz6UcWJ84Zn5sbQNGWI8smD5sg=;
        b=DMKNjOnJ+HoDT+LGAr72gzF8y69kShqVVD4pNF9x65aJaFtlDEo6MQI+QeGSCAU5XP
         uXZ/IVcMJU9eUhAibNCfYRpJCvWe9o7fvdV1LSgRgcTZgFfnNkAqt9vjfiM5SlmFlsAy
         LYc57gXnlvrztBL4USlHXDmdbW0Y5a9/4ElXEioTJ6/tRaUvovP+sY89tbsOC1l8ofht
         5ZeDB6ZGEe/z/iiuRWydy+IrLKKhwF2nSSVqpFj11foOUqB3Esa24FhpfEq818mzRCBq
         zNuDvfVvV32yteI5FO7fb0wTxNrr00jjn2fnpXjDFJcx7TxleRdgIvvjUn7PWnR5Nths
         WNEQ==
X-Forwarded-Encrypted: i=1; AL+hErFYyX7lX3UYnh7JBM2Qc1ZH4dUbTZHib7KH4CqWA00NQiacA96bBuI9Ae/u8CL8gEw/aMfksR0=@lists.linux.dev
X-Gm-Message-State: AB4q+uE6ci6guDtvCfFFEJr3RN2yuTiPrLJCDsqLPw6qdy3Cg+kOGfI5
	DKOo2Q08mC/GunSBRIFeASXMIXiZ34fPnuCie07U87yni+HbKhuJ742t
X-Gm-Gg: AZFdTZf6Mdr1b9hGqbKgV2ZmMc0n9KmdaeayblJOGvskU+/e42QO0BTrJVbnKpUVcoA
	4u+1QP0DGvh0PCku2188qhZ6SiqikcVPwWWJbmNUwQYZU9MCwCyOlnJry6xhok050wFH7QsnvGw
	v3+ZcwffAu/BDr7RETzGuooHt30obNxpbwF6+4XGQKFaZwkF0/VSYGjrVnTFy0fnNZ9mhKoylSX
	hgCHEFYjHmj1u+wD4JtbP4myTHw5k8ULC/8uPXdulwujAhjTsIYayt7aq4ZqooU7VvCIwgOOtRz
	FT7x+3VMiWykXc4tZUvuB8467bak2Fq++iIYUOIIo+6HZ5hWBFe2XlCG5wEfbVR3K6NCpMA7ZjV
	gUPQ3COSLozu7Kn2B/Dd/IuHPoyhNCNbXi0sVjhKO7/Fm0VmdyzAA9FZfROt9TVGENodUUF7mXe
	fNR0gkxVqmtqgCfZHcCIWCbxaS5orP8GrT/NWkrrr7q1aYbwBiaRv+WkTEnH6Z3jjLYjVfdWMHP
	FL6c3zHg/p2fBIrOiivcfVMsOGHmlvNhqIwgMSd5h245ajGDwflHvuGS07LDXnAmef1AxRpTkyB
	p2L2kd6ftD9mpX8VFXy2iIobMvJ62r5MFQwG8YYNPwnI5HQIIuxnEG0v7TnRkId5IfUBM1F0Y8d
	oPbxSqKv6CJu62RrHsrikiSU=
X-Received: by 2002:a05:7301:1e8a:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-389f6393d97mr291531eec.9.1797037314803;
        Fri, 11 Dec 2026 17:01:54 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:54 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v5 2/4] net: mscc: ocelot: fix the offload count of a bridged LAG
Date: Fri, 11 Dec 2026 17:01:40 -0800
Message-ID: <20261212010142.3570196-3-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212010142.3570196-1-koralilgun@gmail.com>
References: <20261212010142.3570196-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

ocelot_netdevice_lag_changeupper() and ocelot_netdevice_pre_lag_leave()
do not keep the bridge offload count of a LAG of ocelot ports right.

ocelot_netdevice_changeupper() returns a notifier value, but
ocelot_netdevice_lag_changeupper() converts that value with
notifier_from_errno() a second time. When the bridge join of a LAG
fails, the second conversion turns the error into a value that
notifier_to_errno() reads as 0. For -EBUSY from
switchdev_bridge_port_offload() when all hwdoms of the bridge are busy,
the value is 0xfffffff0, and __netdev_upper_dev_link() keeps the LAG in
the bridge without the offload. With the bridge patch of this series
that counts an offload only after its hwdom is set, a later leave of a
port from that LAG then hits WARN_ON(!p->offload_count) in
nbp_switchdev_del().

On success, ocelot_netdevice_changeupper() returns NOTIFY_OK, so the
"if (err)" test also ends the loop after the first port of the LAG.
Only that port joins the bridge and offloads the LAG, so the bridge
counts one offload. But each port that leaves the LAG unoffloads the
LAG from ocelot_netdevice_pre_lag_leave(). The first leave brings the
count to 0, and the second leave hits the same WARN_ON(). If a port that
did not join leaves first, the count is 0 while the first port still
forwards in hardware for the bridge, and ocelot still marks its frames
with offload_fwd_mark. With the bridge patch of this series that clears
the hwdom of a port that stops the offload, the bridge then refuses
those frames toward each port without a hwdom, and sends a copy to the
other ocelot ports.

Return the notifier value unchanged, so that the error reaches
__netdev_upper_dev_link(). The second conversion also set
NOTIFY_STOP_MASK on success, so the notifiers after ocelot did not see
the CHANGEUPPER event of the LAG. Now they see it.

Make ocelot_netdevice_pre_lag_leave() unoffload the LAG only for a port
that joined the bridge, so that the unoffloads match the joins. A port
of a LAG that ocelot does not offload in hardware never joins the
bridge, so it now also skips the unoffload. Before, it hit the same
WARN_ON().

The test reads ocelot_port->bridge, so it does not cover a port whose
pointer is stale. Three paths leave it stale: a later port of a LAG that
leaves a bridge, because only the first port leaves; a failure of
ocelot_switchdev_unsync() at a leave; and a failure of
ocelot_add_vlan_unaware_pvid() in ocelot_port_bridge_join(). From such a
state, a port can still unoffload a count that another port holds, and
with the bridge patch that clears the hwdom, the LAG can lose its hwdom
while a port still forwards. These states are older than this series.

When a LAG of ocelot ports leaves an outer LAG that is a bridge port,
ocelot_netdevice_lag_prechangeupper() passes the inner LAG as the port,
so the test reads the private data of the LAG. The read is in bounds and
never matches the bridge, so the unoffload of the outer LAG, which hit
the same WARN_ON() before, no longer runs.

Keep the end of the loop after the first port. A loop over all ports
of the LAG also needs a skip of the lowers that are not ocelot ports, an
undo of the joined ports when a later port fails, and a leave of all
ports when one port fails to leave. A separate ocelot series makes these
changes after this series.

The Sashiko AI review of v3 of this series found the double conversion
of the error. Claude Code found the end of the loop on success and its
effect on the offload count in a read of the source, and a separate
model instance found the effect on the hwdom in a review. All effects
above come from a read of the source; no ocelot hardware was available,
so the patch is only compile-tested.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change and this changelog under my direction; a separate model
instance reviewed the patch. I reviewed the result.

Fixes: 41e66fa28fef ("net: mscc: ocelot: use a switch-case statement in ocelot_netdevice_event")
Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 4d45e136f08f..35fe6c2e8274 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1485,12 +1485,17 @@ static int ocelot_netdevice_lag_join(struct net_device *dev,
 static void ocelot_netdevice_pre_lag_leave(struct net_device *dev,
 					   struct net_device *bond)
 {
+	struct ocelot_port_private *priv = netdev_priv(dev);
 	struct net_device *bridge_dev;
 
 	bridge_dev = netdev_master_upper_dev_get(bond);
 	if (!bridge_dev || !netif_is_bridge_master(bridge_dev))
 		return;
 
+	/* Only the ports that joined the bridge offload the LAG */
+	if (priv->port.bridge != bridge_dev)
+		return;
+
 	ocelot_netdevice_pre_bridge_leave(dev, bond);
 }
 
@@ -1564,7 +1569,7 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 
 		err = ocelot_netdevice_changeupper(lower, dev, info);
 		if (err)
-			return notifier_from_errno(err);
+			return err;
 	}
 
 	return NOTIFY_DONE;
-- 
2.43.0

