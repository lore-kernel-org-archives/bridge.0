Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848483;
	b=lOBYIToTp3DcGoMOB2Ri8FCDbS+4VgJeN9nxzmjsAnppWu6LOcChrecbfUHP1ByqYvIw
	 MKo3HvnYmTmdjeJAH1UQEcDWTN4c2rFI2UeZGdiF5BDYIHYob+kr7Gy7tfsmW+63B+goU
	 Go1HVbJyydED/jHo4BKHrkHBcjkkchwdVduWlollLo98s053XJFyoJrGjXqOw5Wct3ww4
	 dgN8BlDZYnmCGGWbK0LKm8mOXlfiFxZHNI+9NRFGnlORtelnbqnieibtCAusX8MOjddR1
	 23DjMdS6cOrKLrqbZD/hp5Jy5S+yt+kLUeACnC1LKs1/XNgDwfjuAWi5o7QgrSYYgMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848483;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
	b=Z3Y/lSnWbpnpOoKbB5m45xwEl+9fD2LZdjbs97nIBVXUvYRZUAGFL1qguQ+SHsjkDear
	 4PxBLHWRUHBaAgFGdSeRLIug+idMnNRzTXqwyO1E9l9YIpRBy0lLAnbnfvcXkSBDlyAXV
	 ucUCuUyv8FrFNxemkzoRiczZsxv4FjSlwgjb4qTaaADpboxGBEc6swIoOeZSsg1waztnB
	 NL+Vr5+PaEiPsrQ7AvI/EIXRU9gff96pI3u1XZFyYYur6RIXgCOsXIxLcdG2Aou6ttWS/
	 k6a9EQfWXxypjYzceScWCXC/DJ9o/OSTljDHvsL0Oc2e/1ULbRRpX2bLrbZf0AbOssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cYvOIntJ;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB6D606A31D
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 20:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cYvOIntJ
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so838650b3a.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:34:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848482; x=1797453282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=ZHzv+14IqZrvPkIFIaAm++NJMgtZPAoIYarzKFegJZaLNeamcxljoD2HvdS0IYWpG4
         m+rg0IpAiiccxc6/KCP8MwZsrSKVScR4ZuqtjibpdCQznogMCw2/J/4zbuHVLR6rXKbP
         xfyqe2el2iavL2WMEQYnIKVb7H9KvNLNgcPOMbYJf4bkOySavc9QMszDlshkwteAOErB
         3YJkvJ60L0WdScsNt4YmeAa/+80Il/X8wPbj17yUQctLArW7UxwVZwFpWZ+CvYn2cUSZ
         cB/p4xm2g9b+XjT+fHxE5C+n9g1MWw9EFFB6dQIpvkxpHqajXSinbP677gI3DlKxaovv
         zv0Q==
X-Forwarded-Encrypted: i=1; AL+hErFMgJgDtxR6SwevLbvwu0/rq9HcpwRCH6Y3Yg9UyuUg9oL5j//r1GHOk6l16sCkl6PnSvJA8TI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFbnlmHa9DOpDeZyFi2gtilb+CkYvI4SrDuqsXmoBJUU3ZgJDPa
	zf8z/ElwbXBusoh2C7j/arJXFHFXl/4s6Y5GkdmpAyaaOjN/63bZ5DOVR4q49nOmvNrYbV7oyte
	VOuYmvQU8io4mjTiUlW3Kt2vig4hjhDGByTOcXY/UUAgWSumfi2UMI8JEZga/q2kRTYClfu47We
	QRPh6G365VIlPk2x8wi49cnZCUdyoyPoF+sraNcZJRm6+gM6wkwH2EfDcyjak7EJ+Or0OpnY/SN
	gtx03GV50RvTw91
X-Gm-Gg: AZFdTZdz5sAPU56wSwvnjhc72oRwCwikn84TEidvzN9ueSbHr2k9viBX+OBbHVXGiGE
	OPttCfsW1cKdTUmm/ky4ACCCavp1MMbB0lEVBB+nb9WDtlOUvgaULoOZLzXcWEvxpd4iSNUY0GK
	/qnEO+06mBRZW+fjzPYPKBqpJFhdS25NS0qVjthyX2EXsF96ZZ0JZRrD3K+YhB4ajP+X2vvFI/Y
	Ru3DWq7VVg567tnLPOr6XSSVPpsaBde16JQeODQ7ky6LebGF7f7Gml6SKW8geZmLKw7IuVk+F+W
	tlfKVwSmk9Fr1cfQsICrhsmn22Ca/ZfouG5IK6IqaXOEyrAFTfK/XglCfKZlkjWgm5qvISsQHXf
	hAMeCxplfi341+vXf8E25u//LJckhDn8MUJD0pVPlTvwPgmTaHgtsChuox2ALfzHpve4C6vJE8f
	zz//vvbYKtGtY8sji2ko4TZPBkvlYQkt+MhPYFuXRc
X-Received: by 2002:a17:90b:54cb:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b86f3130e5mr4343813a91.34.1796848482204;
        Wed, 09 Dec 2026 12:34:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a04b66c6sm48953a91.4.2026.12.09.12.34.41
        for <bridge@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92135a58c91so35384446d6.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848481; x=1797453281; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=cYvOIntJvanNmrPie1Ub2vyZBlTwY2yWJqdtQW8hFg42frww0lJjmbpDkmTGVuArE5
         Td3AsgCfoR97lC3vxi5CY5/+bXbWbA7D3TGCPEaJ4Y1Rch5a0K4osyP5w26m6JZK9vmg
         AqBiiCbYAm/gUvC22u60jmWLHITZ71yYog9cg=
X-Forwarded-Encrypted: i=1; AL+hErGNTKJmYJs9UG8kYU7cKs0NiQy7qfYaE0TbD5MtpxHspgAer3Vgle1T2ufrHfIXai99gknIC5U=@lists.linux.dev
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57653991cf.62.1796848480789;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57653571cf.62.1796848480248;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 5/8] net: bridge: allow RCU readers of the port STP state
Date: Wed,  9 Dec 2026 12:34:08 -0800
Message-ID: <20261209203411.1103378-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The FA flowtable worker inspects bridge port state under RCU rather than
RTNL. Prepare the bridge accessor before introducing that caller.

Use br_port_get_rtnl_rcu() to accept either lock, read the state with
READ_ONCE(), and pair that read with WRITE_ONCE() in br_set_state().
Keep existing RTNL callers working and avoid taking RTNL from the
asynchronous flowtable offload worker.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v3:
  - Split the RCU STP accessor preparation out of v2 patch 3 and place it
    before its FA caller. Pair READ_ONCE() with WRITE_ONCE() in
    br_set_state(), as requested by Nikolay Aleksandrov.

 net/bridge/br_stp.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f1557..e704d74e4f2b0 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -42,7 +42,7 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	if (test_bit(BR_MRP_AWARE_BIT, &p->flags))
 		return;
 
-	p->state = state;
+	WRITE_ONCE(p->state, state);
 	if (br_opt_get(p->br, BROPT_MST_ENABLED)) {
 		err = br_mst_set_state(p, 0, state, NULL);
 		if (err)
@@ -70,17 +70,16 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	}
 }
 
+/* Caller holds RTNL or RCU. */
 u8 br_port_get_stp_state(const struct net_device *dev)
 {
 	struct net_bridge_port *p;
 
-	ASSERT_RTNL();
-
-	p = br_port_get_rtnl(dev);
+	p = br_port_get_rtnl_rcu(dev);
 	if (!p)
 		return BR_STATE_DISABLED;
 
-	return p->state;
+	return READ_ONCE(p->state);
 }
 EXPORT_SYMBOL_GPL(br_port_get_stp_state);
 
