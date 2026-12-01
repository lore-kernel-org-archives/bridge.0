Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126398;
	b=GPLUrVTXjRSuNBn6NZ9WWegwt2V7Z8Jjnt7Wtqt26F0eQ7HhZ/SDshN7Bbgh3KkqH7Iu
	 R6pS3wyXoDn1OpJ8z/sOroqbNkvb2v9CqgMCmdyHnDeMm28CKAtK6ULPaKh8h1gTu3a2j
	 yzob6LLQKebTrn8Ho/p7G9uvNuUtiObZmqNZrvsFce/y7h94GfqCJrv+SCFluv0bW/lDi
	 XpX44YBOo9I9DEVnFJZFvFVt5jefC1Y53Y/UMeOwtjHbL9x463tVYBjIwb7QaDsY3n70n
	 ZSRdSrDuGPnxGWcK48z6tkWWwXrZKvDH+zRQgTdOvmZ4+avHFavNJxTW9nUFbWe/i1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=X1/5784bp9h87c47vq4ofmB/BcUC+SsbUPhu3qSDb/k=;
	b=WO1HLXtjLe+iGrmaIORKDJFInemIYPt6lvR+z1ldziEZLkjUzurXAo2ReSl7cczT+bBE
	 0DC7D/oidvlcAGIwsuIpBe7CxXfVhF4N7mW2XwgGyx+YuLzgIM87zlQg5yZoBW3uvXXKT
	 mhKzz0mkdNDnosS4zy5iTUefO159mpuwdoOi0Abcqu1hMkYmbmGSJPba31n6sY7hht932
	 jy20CK+3Z49ih688FE5m0PjvalcSxjxfxazgpRMrKlRDz3/ySArBEYaJLx1DUktuRfxhS
	 nRj9IctbIb1gUF/9GtfyP1/jiNWe5y0W9ipFp/j1mdiWx+7h3ChyTs67GDwijo5UPDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Lxh0k7cH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4CB606A6A4
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 11:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4CB606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Lxh0k7cH
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8BF6920284F;
	Tue, 01 Dec 2026 12:59:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X1/5784bp9h87c47vq4ofmB/BcUC+SsbUPhu3qSDb/k=;
	b=Lxh0k7cHpX9L9D0TFsyjPAlFdj20PwvvN8pci1bAHYEeVew9O6lj+Wf/7C7iDNH3QUIw5m
	VvT3aowqm71SLwjuKT3NTYIXc22F1FAc3z2bj42f0wK1Rk3BkNSUHPkijA8PgNwWB3iFE/
	3WiiViUf15MI/HSYtRDrQmfZedwDgtzUkhDleIXvTOo6xXNsL/bgMTKq50mUB51f1wGej3
	qwrSXbQimxNX2Ox56zGWxnGaOOKyijAw+EJ3TrsnkQtnTRtgpFsAjQUyN41e8ng9mUqGLu
	BDcrtBydNY/5mAY8hkZJsPmydVK48N0e2uFHNR1LTttJqsxiAKkb3f7oPzX8fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X1/5784bp9h87c47vq4ofmB/BcUC+SsbUPhu3qSDb/k=;
	b=KkW5AzIBTj2bySjXTO+26AWEBqZJY2pMY1YOx31ln18BR7lfmAYliviWTJOpqLb8axbAde
	P1/mnzzzQPkNtHX1ioLLUDcda0I9ypfwm0xNjLo08xNGA7uH0I/T6idlwuvcPwQ6tmCxR8
	QhE1PlL5rMMNCoSEomTYS0EqtFL9/81KZJbMyaiMZF+Z/jECihiyrLBqiFU0VxKbrekQEY
	STo43Me5FHO/yaQWJrnTEHROrfILD+qmqxT94Nr3jCbc1RfAFWnOmPijGKHYsm0mdBJwe7
	nF5PwOf27tah1sMoIc19ZoOfUAHlKdYsW08f0FRwvVRqi0pBsnNSDfYdJO1Iuw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126392; a=rsa-sha256;
	cv=none;
	b=eaTWzEEnvwJ2RjanU0Q3ZRrIfgYph17VcJTeRnFX0nWxOUKZPOQPXUPt576grDecmrYGBw
	yoWhbOw2EEKoWcRbRxgWmfbZhK2TZPrZaa27EGwvioh9aiGTzDhypFpPgAIfN4tH+beiQv
	xZCQzNYDFFmg6GZyQw+0f7SouZ7BaOzKuG5DLvqu9f2oTQHEP1kAXXAP+V7+AKAqsmmCNR
	eh+5JFNbZXaDjfX4qdTOxwuwqPpDXZ276kpgdjGOfAbLoRQVc1bnJx0JZjvOj2QOIikfF8
	CizF04uxwzKrYKB6mIsK9VA10PEXgIJ4VPoWUF/Jl/KDN4KAo+gTCwTfbrWIrw==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 40E23381F0F; Tue, 01 Dec 2026 12:59:48 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 12:59:50 +0100
Subject: [PATCH net-next v2 7/7] net: dsa: microchip: ksz9477: report the
 trapped link-local groups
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-ksz-stp-link-local-v2-7-5dd1201d67c6@pengutronix.de>
References: <20261201-ksz-stp-link-local-v2-0-5dd1201d67c6@pengutronix.de>
In-Reply-To: <20261201-ksz-stp-link-local-v2-0-5dd1201d67c6@pengutronix.de>
To: Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Daniel Golle <daniel@makrotopia.org>
Cc: Simon Horman <horms@kernel.org>, 
 Florian Fainelli <f.fainelli@gmail.com>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
 netdev@vger.kernel.org, bridge@lists.linux.dev, kernel@pengutronix.de, 
 Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Tell the tagger which link-local groups the KSZ9477 family and LAN937x
trap to the CPU. The tagger then no longer marks these frames as
forwarded, and the bridge can forward them to the other ports of the
switch, as group_fwd_mask and the STP state allow. With STP off, the
bridge now also relays STP BPDUs (01:80:C2:00:00:00) between the switch
ports, as a software bridge does.

Tested on a KSZ9893: with the group_fwd_mask bit for 01:80:C2:00:00:0E
set, the bridge relayed 20 of 20 frames to that group from lan1 to lan2
with this change, and 0 of 20 without it.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- Commit message: say that the bridge relays BPDUs with STP off
  (sashiko).
- Drop the helper comment; the field comment covers it.
---
 drivers/net/dsa/microchip/ksz9477.c      | 1 +
 drivers/net/dsa/microchip/ksz_common.h   | 8 ++++++++
 drivers/net/dsa/microchip/lan937x_main.c | 1 +
 3 files changed, 10 insertions(+)

diff --git a/drivers/net/dsa/microchip/ksz9477.c b/drivers/net/dsa/microchip/ksz9477.c
index 095830fb5273ed4164af7955a5485290bf1e9c6e..17c55e4311eadcfb7974219c351aa7d88ea2819a 100644
--- a/drivers/net/dsa/microchip/ksz9477.c
+++ b/drivers/net/dsa/microchip/ksz9477.c
@@ -2127,6 +2127,7 @@ static int ksz9477_connect_tag_protocol(struct dsa_switch *ds,
 
 	tagger_data = ksz_tagger_data(ds);
 	tagger_data->xmit_work_fn = ksz_port_deferred_xmit;
+	ksz_tagger_set_link_local_to_cpu(ds);
 
 	return 0;
 }
diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/microchip/ksz_common.h
index 7b96d110b1f64f4226ee7a371da38cd7e5b3767a..76f08e4dd9235912b9515b6431284745f68c4341 100644
--- a/drivers/net/dsa/microchip/ksz_common.h
+++ b/drivers/net/dsa/microchip/ksz_common.h
@@ -7,6 +7,7 @@
 #ifndef __KSZ_COMMON_H
 #define __KSZ_COMMON_H
 
+#include <linux/dsa/ksz_common.h>
 #include <linux/etherdevice.h>
 #include <linux/irqdomain.h>
 #include <linux/kernel.h>
@@ -836,6 +837,13 @@ static inline bool is_lan937x_tx_phy(struct ksz_device *dev, int port)
 		dev->chip_id == LAN9372_CHIP_ID) && port == KSZ_PORT_4;
 }
 
+static inline void ksz_tagger_set_link_local_to_cpu(struct dsa_switch *ds)
+{
+	struct ksz_device *dev = ds->priv;
+
+	ksz_tagger_data(ds)->link_local_to_cpu = dev->link_local_to_cpu;
+}
+
 static inline int ksz_get_sgmii_port(struct ksz_device *dev)
 {
 	return dev->info->sgmii_port - 1;
diff --git a/drivers/net/dsa/microchip/lan937x_main.c b/drivers/net/dsa/microchip/lan937x_main.c
index 6e95630f99008ea2c02fc4998a004a34d732b2dd..ddb495a0082a237199fc3c6aa35faea85bd4cb4a 100644
--- a/drivers/net/dsa/microchip/lan937x_main.c
+++ b/drivers/net/dsa/microchip/lan937x_main.c
@@ -916,6 +916,7 @@ static int lan937x_connect_tag_protocol(struct dsa_switch *ds,
 
 	tagger_data = ksz_tagger_data(ds);
 	tagger_data->xmit_work_fn = ksz_port_deferred_xmit;
+	ksz_tagger_set_link_local_to_cpu(ds);
 
 	return 0;
 }

-- 
2.47.3

