Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535535;
	b=fFOp3zqvkIwxSzo1N053RRsXZrex89nKcvMp1SJlKowy6aM52urGFv2JFKTBlx62JnMW
	 EWMPzTT7RYFS6nOV8fcQVZpIHc5tLLIIe1fr/pWD+Tie9d7/yzKxlwTj7CtylDE8kUkCg
	 XzrDA5jM3+1IoH4l6Q2upXXQted/J1VcN5I7BXfUShg34dU3oroCMfyv3p9eAQ1bp7Qb4
	 D2DW9tOAT9ZGyRGdhv6nk0HXbixTKVUMt+sR2vak+FRB6snAc2abtrWDIOcHMx6VnCPzo
	 zemCqo+1btcFrkhapPrZ9jeTCmlrqMj+bqph4pP29SwMOe+TMRG2O1FIhAR4hUHChTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535535;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
	b=L3cpYyetLWp0Bch6S104fV6L3fYjB1ju5ljixXQCBFbYM/V7QN7ueY+waMTDCqkbFJxY
	 9buDgqj5u4+oA33nzTiEFAr2KyYDPcPGMJtq1ja6gMVwg28JxmeF/xXBbr86eexCjvlHm
	 POrz3wdpAPbZjdb+1oDITLbcK4XGZROgySTkiC1IZPhLOn7+vXSpV6N+f1KpnAiECOXRh
	 YBHc/9vaYKzx2I0gR0iCUA4gh0dVq3eqM3ADc98qHrd1PuL0Vy2eclzhGN2xJzPdnxgTQ
	 3UTOou/CksOBmQENalVrWRRA4CjhG23HpmuBja+rAINpxmDYzbDnT6oPZ1K4tK6GMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UuoIaYeC;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8A3606A6B0
	for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 19:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8A3606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UuoIaYeC
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so884839a91.0
        for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 11:25:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535534; x=1798140334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=NnW9Etj/p2V8aAJDZyRZKnQykSrE5Iw52BwjBcznDfOoS9qw3QPmhMsimNLpZOjUev
         PdJgzK/ZJYz6CBAPSZF7TNJnWYsqVwJzaVM01kt0y6NPOOgJaoLFTMo+vSZIlJbYQ0XG
         ITenPpH6h4P6FNGJv1g2rz/04Ayfrkfht48D+H8F0BO6qiyjLoOokj6HIafDLM3gfuQE
         zpmAsZhRkNFwr3mac/mWEp75ew9q2q0ZlBycQOmqP5VeEWhylPuoq69KXDwCr0XfdNYa
         1r1X1bnntuMnGFPdtHL0RqU+xfJrY/+eDKtmsPXdiSnvTSgiXhd8lxEF643RGepmiNwl
         xu6A==
X-Forwarded-Encrypted: i=1; AL+hErFJKx2GdarQcQ5DXzC/xVSwFJVtlHwSJ9fx3UqAEmv2+y7Sd0RjpG+9dLQpVwYmdt+NDzrukUI=@lists.linux.dev
X-Gm-Message-State: AB4q+uE03qvpvTH84Mg1iD23SshF05yWd+PNrv/jN3g+8wq24fdm3Wl6
	4hMRHPdrcrhPCLXmxjO7ldySgXnvnsPF39jaog+UEnkKY1BYh6APyzP9jfXwKGj3KtlpNEff50D
	GCa5j4kH+l5xlKcERR6lPuLTbdIzKOhU+FdVEZUcPANlxcA9/bLtoERMjWCFZG7A8nQpXEo17w4
	moMaTkIpPoWRquU4Zl6rmWE1FYmdWI/FNUGLUQnmks40GZI4cbbCJKaqJHd+ncKpG9+9eKJhebm
	t0PjHJYH7HAlC1c
X-Gm-Gg: AZFdTZcooKNVnNHugy10SIa3lf3Ci6wzsPt4qWhOG4CfHG36RA8RLT33qlw7puCFP/a
	AxV7yYlLk5xUoPlcL9VIC+I8hm9AZIDr2FB50ALglqkdelsQqej65zIPmQ63yvbJmJnLguCaZsT
	khA5JwkOtYU7rVOuFUiJ66SsZx4x5EQCTL+q+DUDFznExelyzZIT0ZPpxlmzvgVXvQNkGtQfY74
	eNXnrs9xtimZgqK0d7XGdn7NWuQwCN12sNh+s+2c1NOYGyEgPMJ9VaFtQgRjuEUew4nA+ARBX6u
	rDS7Prw+5HvfAIm89ElO6S8QmHn4ogpTxVeFqq5jbGe3pL8FvbomfeNUV1HR0zb9SR8FHzov2Hb
	C07kai2Ixhcp1rV+IT0QtuZXLNQwUl0LmYM6x7t/q04KfnWfbwEd8+6nQH4X6SWcmVcsPHWquNO
	oVWISOEN/nL4FoL6Fslrm6m+ifJJBZrJttWNi0Dy5S/ca6QXFs4bQ=
X-Received: by 2002:a17:90b:5643:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b9701a1d09mr1542054a91.34.1797535533867;
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9510bc434sm2557309a91.2.2026.12.17.11.25.33
        for <bridge@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso261831785a.1
        for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 11:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535532; x=1798140332; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=UuoIaYeCrmastcH34GczdLAt2eJOoHYxaWnC2uZBk6FeGF/MalpdtM28YwSLMJzP03
         3V7r4NHX6lDPM/d6CYmzk4CcTq9XrUaQj9sHhsoBJ2jZ/r+bDZw0xXQf98IDh3jFQc9s
         ztL1CmQ1xuIXVxnvxU9C7RW+a1KOkXc/ZVqOU=
X-Forwarded-Encrypted: i=1; AL+hErGezF+EvS6xEXz0AFCSz/sm9OZjUHZH5tgoIeWCEjI/c5qDSE2ucyqyIxpQqvcMUtTyEOBP7Ac=@lists.linux.dev
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837184985a.23.1797535531822;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837179085a.23.1797535531125;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 5/8] net: bridge: allow RCU readers of the port STP state
Date: Thu, 17 Dec 2026 11:24:54 -0800
Message-ID: <20261217192457.2164510-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
Changes in v4:
  - Rebase without changing the bridge STP accessor implementation.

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
 
