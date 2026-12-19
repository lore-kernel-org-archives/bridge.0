Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679655;
	b=ycjVSYvzIcSkgfG1/bjIO8Wk2Yrfzs27G7x3Ml27GjKBfYpaQVaAf44LALGFKxHo0M5P
	 Dx8otq9IvWNE/g9pUBp/oktsQLy6dWEPqyjnIB0h7F50PIP/8a1lAA5YI74frtPopgrDj
	 nCFcJ1iQmVicVFeq2xd1RINqyx3k7lLXAQxbjqdLCTcGjD531HNI/8M10VqPly1Ym992h
	 Fi1vjQja01H94LDB7/XzX+k5//4e2yvoJSeXV35ms3OIclwFi/26+ydjamlyCkWpRKG1g
	 K+r/Io4GJ3KBpTtdIcl+wC7cMrB5v6xk/37JA8wXnKSMV3HqmmSaEQIb5VILH5pwClw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
	b=uHjy2N9t7J92rPu7DXFdcOt49UW+JmHaa+gqthZQHI0S7URJjC/eTfzqL/Ddk1Smt/Dz
	 onbdGFOfWiOWvf7+1cDeY1LyO4w8OWXJ/3MByPT3IayHFXENXqba6Wu0gnr1ShWrZ2iGY
	 02nb3W4N0lZHHBqS7Ezh5AcMBDLKqpsRI4vP2IJInYkqs4wmrs7DRxGbPpZ0dzZxcTsl/
	 1IF1ogH3hN7bonoS7eem0J777l89GWix65x1as52AeL9ffw+Ysd6o1Dh+cq35RkY5XC8L
	 pwT5KPTCsyqQ12hgxY5ydCWuJh970IsujD28PnEUrQ4thrtvm1mH4LbyUyB+GBtbxlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qTO7FHN7;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9552F606A681
	for <bridge@lists.linux.dev>; Sat, 19 Dec 2026 11:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9552F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qTO7FHN7
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5690bc00e9so472335266b.3
        for <bridge@lists.linux.dev>; Sat, 19 Dec 2026 03:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679653; x=1798284453; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
        b=qTO7FHN7L1w357LyUEmEU706yY6Y9P8Em+BUT8SiuVmRanYZpy6mx1N++YFr+YCH3l
         NB95wsejE+16KFqYX7k7avYZ36lgazKawDCN60p4AtF1b1dqzFD8m34GGkLEiQKGPuXY
         wqDSzLPDrRePyLiE9v5tIxw2UyY5o9htPcvuIwWPDXnvZgPFIW/hkXteWUkk9yf6pFpY
         fHE7KQN0jW/4V7/cwWSElQdOZQyqDCGmsWAXr/z4QU2oCcbpooWyjzuA5fkhAAGM9jWN
         gfexIBsu0UdP4vZ5izIsvz3RMCgsdjo/aofqIezBbYeXFvL3bbxBY3Oq6lLlK2DzGWJe
         Xavw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679653; x=1798284453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
        b=BYIRlbjza+fDkAVyKbLLfS1NnnliK06Xn6JEqCdYYoo2pVRNH19+cbFsF5cpY/Cura
         uhsXOwUwMT51mB8OfEylahAymXoJijgqoVlAlB55MBHigmmZH4jTNqCwAZ0+i23CDDDN
         za/v6w5RNnlgNdgYiNxe5gog1aJvv1xFtqf+6KOVDTxjoPKsNq50IkeWYEhhLLVIJ/zo
         ab/VsKIJkB4fxTTASKwY+fbSIMK1vy20GMA1gIU55SQT06/qXuPHKFQuPnHoxthla8hk
         +g5JunXy0yAOFQwUoaeWcf3TyDW7jW4HPZISIS8oHep3Yl0kdQrwufH2icNY3tSFv39F
         lOzQ==
X-Forwarded-Encrypted: i=1; AL+hErEBeh5LGWf5GR8NIu2FeKNzGC8lPwFHoYzeCpIbHhBtOEhCMKb0zE4dHL4Vnb8cKy5JzimCzjs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZrZkjQaQ/eaIVBAAfzFw9dTiSlw03eu6cCUIPTwieVXxz/oaO
	uFpRVSJ3Kibw3o9X5j7gD1azNnk/j9MMZ9VuTk0qP8gt6X50KK+FZvOr6STXKVXL/w==
X-Gm-Gg: AZFdTZfz3M0YKzPiTEXZi53iIOUrh9SKaPwVIHUhTAi66fCd8nq1+BwPXsUhSmYgMcK
	Vaer4349cokEiQTcHfc771XIhOc/8rXS83Peu/m2YlcpVUrBjOgowTumVlqQYjNjahMtJXbXYit
	Q/S1vzZN+XfYMLaPXtEb5m2P6fZTiKdzV9q3tvwfBCKnS+8fsko7fK1zoEmoiroZbx2B0QXPubg
	rZCpqLdNl/bta0yhh25P6UeK1uLlWBQxg/iUEWos1brH92pK09VqBhyu1Eg18SLbwQbUAfR3s/9
	DgFygQUTMjQNr1/J/c6PWcnHSk+0X7CqqLhC7L9p00NX0hz2FoMoe+/lDxuROz0LJFOzXuSLHgH
	rJ1MiCoKJ8PyHYxUQXeU1/aVrWKgUsj3paERM87z/VHdIcXb431XFwahTco6UALj/dG4eMObGi4
	eINxSnXbhRuPN0dEeBpTnUEAdkng0XVblT1wAkrtnyi5ODBRXkWihdDi3Iu+R2DppzOs/gYf3Oz
	de3qz4vrSC/yOvU4LEYWTeI+iaNbPQCDLhKfC/FV/5ByYeu+sxWCmFHujMczQFLeLzv3jgyMKFR
	MLk5EQPjWI3MYMPUODcc9yt8KpOgSmXrFsXUY5r7/97lc8lwvLEQlJcoracRIpEAj/IbFagUCDJ
	pMAgGG6xhZm2ECD8bthUyauUYpRsQeOh0Ij4Q/2ZeNU6eAS1kAbYg2XOgibh+tu1guYSNqyoPgz
	6AMfn1cuydfwhEY9jBYP0XFSOe9odZ0etqhh1C1xvTsRJj7ICPq2reeJ1RyF1pXVrn18wdbyezX
	ZuA57kir+N5B8p6DW6mehHpzpHwt7Wp4SWwiP1+YdTAReXENH6AS9lAB6QzxDke86SKrT6e8+Wv
	v8rTCub66ci+BOsAaD4PTK+rc/4nla9ReA==
X-Received: by 2002:a17:907:660a:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c599c739334mr68127666b.35.1797679653034;
        Sat, 19 Dec 2026 03:27:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de47sm33560566b.70.2026.12.19.03.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:27:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v12 1/3] net: bridge: fill a forward path only to a port that forwards
Date: Sat, 19 Dec 2026 12:27:28 +0100
Message-ID: <20261219112730.2589380-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219112730.2589380-1-julius@bairaktaris.de>
References: <20261219112730.2589380-1-julius@bairaktaris.de>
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

br_fill_forward_path() resolves the destination port from the fdb and
checks only that the vlan exists on it. A port in STP blocking, learning
or disabled state, or an MST vlan that is not forwarding on it, still
gets a path, so the flowtable transmits straight to a port the bridge
itself does not deliver to (should_deliver()).

Add br_port_forwards(), the port and vlan part of should_deliver(), and
fill a path only to a port it accepts.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/bridge/br_device.c  |  2 +-
 net/bridge/br_forward.c | 26 ++++++++++++++++++++++++++
 net/bridge/br_private.h |  1 +
 3 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
index 0a1ce9e59a4d4..f5860e88dbe95 100644
--- a/net/bridge/br_device.c
+++ b/net/bridge/br_device.c
@@ -402,7 +402,7 @@ static int br_fill_forward_path(struct net_device_path_ctx *ctx,
 		return -1;
 
 	dst = br_fdb_dst_port(f);
-	if (!dst)
+	if (!dst || !br_port_forwards(dst, path->bridge.vlan_id))
 		return -1;
 
 	if (br_vlan_fill_forward_path_mode(br, dst, path))
diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
index 321e63495548c..3015b28905bd4 100644
--- a/net/bridge/br_forward.c
+++ b/net/bridge/br_forward.c
@@ -31,6 +31,32 @@ static bool should_deliver_vlan(const struct br_fwd_dst *fwd,
 	return br_allowed_egress(nbp_vlan_group_rcu(fwd->port), skb);
 }
 
+/**
+ * br_port_forwards - whether a bridge port forwards a frame in a vlan
+ * @p: the destination port
+ * @vid: the vlan of the frame, 0 without vlan filtering
+ *
+ * The port and vlan part of should_deliver(), for a frame filtered at input.
+ * Called under RCU.
+ *
+ * Return: true if @p forwards a frame in @vid.
+ */
+bool br_port_forwards(const struct net_bridge_port *p, u16 vid)
+{
+	struct net_bridge_vlan *v;
+
+	if (!br_mst_is_enabled(p) && p->state != BR_STATE_FORWARDING)
+		return false;
+
+	if (!br_opt_get(p->br, BROPT_VLAN_ENABLED))
+		return !vid;
+
+	v = br_vlan_find(nbp_vlan_group_rcu(p), vid);
+
+	return v && br_vlan_should_use(v) &&
+	       br_vlan_state_allowed(br_vlan_get_state(v), false);
+}
+
 /* Don't forward packets to originating port or forwarding disabled */
 static __always_inline bool should_deliver(const struct br_fwd_dst *fwd,
 					   const struct sk_buff *skb)
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 4125289f72648..6e184fdf0f552 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1054,6 +1054,7 @@ int br_dev_queue_push_xmit(struct net *net, struct sock *sk, struct sk_buff *skb
 void br_forward(struct net_bridge_dst dst, struct sk_buff *skb,
 		bool local_rcv, bool local_orig);
 int br_forward_finish(struct net *net, struct sock *sk, struct sk_buff *skb);
+bool br_port_forwards(const struct net_bridge_port *p, u16 vid);
 void br_flood(struct net_bridge *br, struct net_bridge_vlan *v,
 	      struct sk_buff *skb, enum br_pkt_type pkt_type,
 	      bool local_rcv, bool local_orig);
-- 
2.53.0

