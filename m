Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585144;
	b=so5RWMB33eDmResSEKRG6/oO4WWEAcrE1Iz2ysga60uYubI2fWyuXMO2Vvzx0kpacM1F
	 X2sqGna5BWPpeNFstMexNd/yT7/D/kcJL6wFSz9k2JCL63V0JGy3jK0xj1EJa9Qr9pxDT
	 TtjJVmyihTDFFqpNfU63laPhcHc9X69UWbWYsoa/IjHwBPsUK79F6YGTbsx2/8VTyt61c
	 eFOc7YeteHAVPHlpOkyZpiCRAt/NoByhvsuFAsp3QCoKAr8UtGonBNdw6+M15eB9PGDTv
	 mSwp+haYjgwIDVBKnH6a2BKa9D1PSg4SLrpNRt56PfyqVHTgC/XWP81Ldcp5KH+3SNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UUHCNxWymSO6G6oFOTyfucUKv2ntWvPYMb8LL71thPg=;
	b=py38ecRrxfwfpy7PKU354CbvhqG/q9dQ/5xqrTHQckhDigGjxSsKWr30sG4jxeTV0uFo
	 8SXRB6GdvT7IXGcmcvLbWRVrYdYZJbxOvhH2rxvfE1hP8df/NoBx6qf67r/otsqf6bfSO
	 dID0PZBMELtJEJLM6LPJn5ad1a+hIlOUhgwZq8evQ0wPsMudDFWdoMHdDxHhZKBL8zn5S
	 lUu8KcnZNpxfkFkCtWSeMlmXFAuhVQSfb85O5rsUN/35C1zr/u2j823XSy34qIOPpCK2U
	 29LjotP+JHLdLMe5mbq5M8QdAHjz3vPRmAW6f/I8VRAN3C/jb4yqPeSx0hTCeAqQfGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SpdmUOGz;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4619E606A32E
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 09:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4619E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SpdmUOGz
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so2202076a12.1
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 01:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585143; x=1798189943; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUHCNxWymSO6G6oFOTyfucUKv2ntWvPYMb8LL71thPg=;
        b=SpdmUOGzVB3iATBXm+BzVOdhXEosTvTRuDJas4guM8J/SSsan2dspXB+6PAz/PEVDo
         Fen1EGk5JpmBDzeKZrahOEdkuMyXznmN4bG8MMDlusQdH54xZwF4Qk/QpNqGPZDDjdKI
         w4WGVdnTE6sUgUyBQo63/6hE00QGaENXaJFMY766Dt9OqWxCgAR4ZoJ7YI7cLMgsZmYu
         OcROGQNjvPLb+q45LOA7zNOYZUocecpRQpAj+/gPcAt1lBgT0x14iRBViVyqTR6caxu3
         jYVs+o8H9T0wP3DpSkMgGPzGMgSP+aqeV8hJR3uy3ZpkqNUQH1DthaLIU7GIiKUArdv1
         YP4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585143; x=1798189943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUHCNxWymSO6G6oFOTyfucUKv2ntWvPYMb8LL71thPg=;
        b=IZ6hfTHaRPA9XIt5Kc/XyIcN7505rwhhJMHqyEaKNWFN9nEtMPkmAXFhZ/F8AqiTb3
         C3vQFebObKrttSNngObkmTR94vIY7UCt1kaWs4PGhCYIE09c1HGbmvfIRvESL156XmID
         zKlP+eK0jlc9ST/qG8kh1ZTQwL1MMVjDSnoFK6HxSIEDy9wCCIc16GvwNY8b8ZAwQtRE
         zlEeYukypbMd1EU+9q5NfGuHJ8a1YE6sakGSKR3eFpe+AAdUPGZTJUWBv7vkZR3QbOk9
         fex6NdBcNtBY/6Glskc4Z8FVyiwmiDBbx8JjgqCOD9UyqHAtq5T5M2vDyGZI4rXIPTHw
         RRHw==
X-Forwarded-Encrypted: i=1; AL+hErEoo5FIV2Zwoltb0jrRB7F/8qRYNiXr4Z+Q2FihcNBGes/uuFY5jvnmiM22p/JClhcBgJHRbgQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFk3+KYd6V38+UeUudhX2PgKIFk7HTCL/hA8T9ObDPmTuRQWlD/
	vtFxZTCcG9Wln5BJJA7afFK9i0EgeMJ71HB9gx/rN9nkZvfLz1czX9irPH6CWFFYvVbWujSrbif
	wqTBB83BF
X-Gm-Gg: AZFdTZdaZ2upFoT2v8tYWQh2yyI7gwy43DLYeW9iFF7fQe/+TeVJF6Vtlnh/Y4XUsMG
	dKXZ903PKVD+HQb+eDobiTWIJz7ydzepXH4ZDHzBBLaDoLhnXyxsA8xPUu3Bs4eNmIg9GCFSqAJ
	b8kbIK9xn3pHQDIitpKoToRuygNTBZ51d1E+susMHaZ4AmveU0rjxgrL+qoqC/U8Ef+V9ZpPfT2
	FeN99xL8/9nVlxMhAqkfFxCNz/PZXooEvjIlvtKkIle2/cvNXP0YTSdquinMQXmIDB13oUylVCG
	CPlGyi41nGjyKsscLJFevU31lcGWP7rRf4854NMvRMHzfBYcWV/I/C2L3LQlP2cvMENrw0lDB1t
	ZC2z/fARI94aF0GMVsULm6PGzJqorSVbTrd2Noq5J6Sx4NAkDnsGkWNv0R+slXLGVb2wn1g8Bn6
	lVFGU0ufnYhOH1pEDoRNBQmydyiG0g8kZ/QrAP5ikE0mzpJu2O7FsCg4hxmIq2otfc8zQ5TmfiE
	CyT09rnHtlaQkYnQ2rI90zXKT8MnHgVx4/0E3YnZ9SMo3zqNhSUSG46jE9vc5pmGd6PE8dnWr1L
	PPaih56Y5tpLamrEnJXmk1BC+ikI5HMS1vF/yO3gvdszXjOAjxEUgUdJw66aLfagAZqIGN4BONm
	C4p5+KMQlhCCY+rdmcHyPkreHAmevodamIZErC2fimdVMoLCwgBARkj14lZQWh/nd1Zl8dQJnY4
	NyLRKbc+zM+mSmg7HU04ysPcreBQUVDCG0eAAHBUn2+uzTnIGuJ6fiBIHxB/PRYCvTcFY0T9p5m
	Rw8xBCZWQWJL9d2FGnUzyX/FTb+pSvN8gHaxVKmui7R5lApf++bOx5EZ35uN1PZ9qk3QqPCnZkO
	U+YHkv1liLMvjSU16eqvlNvsm4GLhrmiZoHlyBdWb/ptm6s0n4YjGmTMT11Drupx
X-Received: by 2002:a05:6402:1e92:b0:6ac:bd53:d29a with SMTP id 4fb4d7f45d1cf-6cb31afaf82mr2634455a12.3.1797585142621;
        Fri, 18 Dec 2026 01:12:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3757851a12.31.2026.12.18.01.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:22 -0800 (PST)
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
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net-next v5 3/4] net: dsa: grant TX forwarding offload only for a bridge with a number
Date: Fri, 18 Dec 2026 10:12:18 +0100
Message-ID: <20261218091219.1546567-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218091219.1546567-1-julius@bairaktaris.de>
References: <20261218091219.1546567-1-julius@bairaktaris.de>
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

dsa_port_bridge_join() hands the TX forwarding offload that the switch
grants in .port_bridge_join() to the bridge as it is. The bridge then
sends one marked copy of a flood for all ports of the tree in that
bridge, which share one hardware domain, and the tagger has the switch
forward it in the domain of the bridge, which it names by the bridge
number: tag_dsa as the virtual device last_switch + num, the tag_8021q
taggers in the VBID bits of the bridge VLAN. A bridge with number 0 has
no such domain.

mv88e6xxx grants TX forwarding offload on every chip with a cross-chip
port VLAN table, whatever the bridge number. The number is 0 when the
last switch of the tree has index 31, which leaves max_num_bridges at 0,
and for a bridge first joined from a chip without the table in a tree
that mixes chips with and without one. tag_dsa then sends the one copy
as FORWARD from port 0 of device last_switch, a physical switch. The
port VLAN table, which limits where FORWARD frames go, holds for that
source the ports allowed from port 0 of that switch, not the ports of
the bridge.

Grant TX forwarding offload only for a bridge that has a number again,
in dsa_port_bridge_join(), where the grant of every driver reaches the
bridge. The bridge then sends one unmarked copy per port, which the
tagger sends to that port. The tag_8021q drivers set max_num_bridges,
and dsa_port_bridge_create() refuses a bridge they cannot number, so
their bridges keep TX forwarding offload.

DSA refused TX forwarding offload for a bridge without a number until
commit 857fdd74fb38 ("net: dsa: eliminate dsa_switch_ops ::
port_bridge_tx_fwd_{,un}offload") took the grant from
.port_bridge_join() and dropped the check.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
New in v5, after the hosted Sashiko review of v4 of this series. In
QEMU with KASAN, with dsa_loop given the dsa tagger and TX forwarding
offload without bridge numbers (test-only changes, as mv88e6xxx with a
last switch of index 31), 20 broadcasts sent from a bridge with two
dsa_loop ports leave as 20 FORWARD frames for device 0 on net-next, and
as 20 FROM_CPU frames to one of the two ports with v4, in 3 of 3 boots
each. With this change each port gets 20 FROM_CPU frames, in 3 of 3
boots.

 net/dsa/port.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index db835169186b8..296738c6a85e3 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -521,8 +521,11 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 	if (err)
 		goto out_rollback;
 
-	/* Drivers which support bridge TX forwarding should set this */
-	dp->bridge->tx_fwd_offload = info.tx_fwd_offload;
+	/* Drivers which support bridge TX forwarding should set this. The
+	 * taggers forward on behalf of a bridge by its number, so a bridge
+	 * without one gets no TX forwarding offload.
+	 */
+	dp->bridge->tx_fwd_offload = info.tx_fwd_offload && dp->bridge->num;
 
 	err = switchdev_bridge_port_offload(brport_dev, dev, dp,
 					    &dsa_user_switchdev_notifier,
-- 
2.53.0

