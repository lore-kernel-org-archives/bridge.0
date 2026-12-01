Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126395;
	b=5ZQT7TEyXYjxJXtm9VDj/qbMSRq8s2PTlgQClDmJqzgF42pHp6DP22Jjl0yBwtcSwFz9
	 qhrT05R7BJhaAb8CrI+GnMa3HcPpMVE+tk3FsA1qJc+1TKQvmpHDIIdRgZLARHTCzIdtq
	 WNZr1lZ7rTr/WZhSStLP/wiXv3+qgGNKsS9nY+j3xIYOCNv8mWLPprW2F6s8AQnBJi4ii
	 R19dJibQHh4IQEhM1vJf68Cd8PxddV8G7FNLAnOvpOZcy9qq4zZsy7lx9KfgHMTdjzKD/
	 /cG7D0K5NIOHpx5rLz9emgJGFc0bKeofz1P3+IHkuWC9FY36MFrvJd/AY4zBktz22iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Cilgk1NqelSMgC+XD9RCttqZTdcx2dBL8eCfgd7D1kQ=;
	b=du9wC/N0Tgfv2dp8vO5AVbnB0CMTfh09IJrOMn3fooBEvUiBv4Nr4TnHasHp5n0f13QC
	 M0rhHIHvNXy57XpWfH9/RzrR39mDZ9+X6Vmw7BpRiWfYHjrS16nv9m1wbsepeFFmVsPN8
	 xRsNYzP2vYmSq/yF9+BAV1+5/eKQJKtXGDYG1IQ1wWWxcfxuFKOqUSaIg7fWZy6MZsvGG
	 Ss9MVVdxT5Y/hlyKvSnycNW/2OZVcIRA+pG83Y3E1ZK/O0kESNB8Qw9fS+3sOwUdMZBk3
	 fqM8JBO6KrJrS0oYUUuZQ7puXRWFCuat0YC5MSmqX4DjyMr/SUe8SSXYTmD81lT5gSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZizRzG3O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3E1606A320
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 11:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3E1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZizRzG3O
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 573B2201A75;
	Tue, 01 Dec 2026 12:59:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cilgk1NqelSMgC+XD9RCttqZTdcx2dBL8eCfgd7D1kQ=;
	b=ZizRzG3O5vDIczmy5g6qH7yooGy6PlGLDBZo2Mc1TGT4z+kgzNJ54W+lazMCKMKBA8JNeO
	ODiKvrvsLopw6ZxPKGPI6yUqikfjSjtPnpjUSloolsGW7xFvD9S2UdmxVOLuEDDhnqeSrj
	OVeJMpidbafvkt8HxD6I3obWZbZ3L5y4pmeq66uTydM/kSrGwmUO+e4bQAZILDXZWnGivy
	oyKwst/oO4OwFvyMwqibWFeAK8NhED8QxHMgQ8kXo8A9BMHEpB4FZzk13NDy1OOtPYSbFo
	OU9mXzUtzdVoYtvBwqOcL7Fe4I+cwSNKR7xNq+TBILJGgYS2ed2oXqTDBEqvzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126388;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cilgk1NqelSMgC+XD9RCttqZTdcx2dBL8eCfgd7D1kQ=;
	b=D+/ZU/LalxVO/lRuYYKtxOWKg6oQY2Ik3KB8N9u19qMw24ieYLRu2iR4O8JIlN3/QzShpk
	zm8yCYAlw0mtWGqKLy1vJFtijGM1LPPcwlKWgLvmfUcxBi0/998a/0Jg+kxIWt6of+gp20
	RCyo7IOs1KDeNZgXxuQ1aSrAvK04Qr0arygF2MWtMYNjVQiTKppDkMaGlIinmk7ZXrCUgk
	HS/N5OT+C9lBWpWNrmm/yLilQxBGYQ6t0sRi1RgWdh1sViTI82aSBBVuBBBhJfRofYpUAu
	iz8UYEb5mWvWACinZl2/Cxxe8/4ZLEIn3t39+c6guCg2gROTot0S8AFI2y/UMA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126388; a=rsa-sha256;
	cv=none;
	b=W7uPjqjNvFfEIkPrI61Y6SO0mFRLLPx3ZAk93jiAJ/dgOt/+uzSrFkH2Ah8YUUjn5kXgK7
	xj3crHCGKYqJJL+Lquje/MEXFv0WGcJQg8ohw9AXEeWB2FIXT1f71s19CgAjiVg1kvhX1o
	hzZRBsASBn45HTPftk6W17cjM4XmkjZfBSyefuAS0NinujOx5RtpxgjcUHQVkjoFyZaaCV
	t3oLyjYzFOGWTjTq45zCk7G/C8E0/Hg66rXVdTzU0l6lWoi1qT5mWkmP30W3i8bO6t9lUW
	Vk2Pcl0eOI6WquxSeZiGfCvIDrsZzVRWo8VSqDfb9ZfMrUF5vfwO5Qh4IApBTg==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 3B41D380E36; Tue, 01 Dec 2026 12:59:48 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 12:59:47 +0100
Subject: [PATCH net-next v2 4/7] net: dsa: microchip: ksz9477: do not keep
 the learned port in FDB entries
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
Message-Id: <20261201-ksz-stp-link-local-v2-4-5dd1201d67c6@pengutronix.de>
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

Do not keep the learned port when adding a static FDB entry.

The switch keeps one ALU entry per address and FID, for learned and for
static entries. If the switch has learned host H on lan1 and a static
FDB entry for H is added on lan2, the driver makes the learned entry
static and adds lan2 to it. After the FDB entry is deleted, the static
entry still points to lan1 and never ages out.

The next patch, "do not learn addresses on the CPU port", makes this
issue more likely to trigger: DSA then adds a static CPU-port entry for
each address that the bridge learns on a port outside the switch.

This part of the code has one more issue that this patch does not
address: bridge fdb replace of a static entry. When it moves the static
entry for H from lan1 to lan2, the bridge sends no delete for lan1, so
the switch entry keeps lan1. The driver cannot drop the old port on its
own: without FDB isolation, the same ALU entry can also hold the CPU
port for a host entry of H, and that port must stay.

An AI code review agent found the bug fixed here while reviewing the
next patch. Reproduced and tested on a KSZ9893 with H learned on lan1:

  bridge fdb replace <H> dev lan2 master static
  bridge fdb del <H> dev lan2 master static
  bridge fdb show    # without this patch: "<H> dev lan1 self static"

Fixes: b987e98e50ab ("dsa: add DSA switch driver for Microchip KSZ9477")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- No code changes. Commit message: say that bridge fdb replace is not
  covered, and why (sashiko).
---
 drivers/net/dsa/microchip/ksz9477.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/dsa/microchip/ksz9477.c b/drivers/net/dsa/microchip/ksz9477.c
index 972703fe7454f2892b98dc507a1cba0a5c91dabd..98211d9835734c52f25dcbf7494df45166bcc8da 100644
--- a/drivers/net/dsa/microchip/ksz9477.c
+++ b/drivers/net/dsa/microchip/ksz9477.c
@@ -800,6 +800,13 @@ int ksz9477_fdb_add(struct dsa_switch *ds, int port,
 	/* read ALU entry */
 	ksz9477_read_table(dev, alu_table);
 
+	/* The ALU table holds learned and static entries. If the entry is
+	 * not static (learned, or none found), clear its port map, so that
+	 * the static entry lists only this port.
+	 */
+	if (!(alu_table[0] & ALU_V_STATIC_VALID))
+		alu_table[1] &= ~ALU_V_PORT_MAP;
+
 	/* update ALU entry */
 	alu_table[0] = ALU_V_STATIC_VALID;
 	alu_table[1] |= BIT(port);

-- 
2.47.3

