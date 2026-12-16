Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434317;
	b=SMU+yJuzO7vHS+iRH0F6UPCiA8VgOow0zVFJLyCbLKKoxU56/uKQiMw5Ca0xonWrTvGC
	 zQ8ft9XtNPgJfG3iMlM3o3/LbQwt2uHNNJJUvZm1J+mfkA4TEpJmIP650k56nA/NFoliF
	 zWulojOI8Ln2tD/T2MqNClqauiLNL1ApwHpVSY4RJC1m4q33BC79JfAPtC/L0gSE24QPC
	 +ek5iW6kxTjlE5YQ5wk0qVJpxTOyNcSIY0PMRrGa1ynCvELyljOMonvDLOMqb5sjp/d3M
	 V/amrExMs02v6GR6n2xKRFUu/+qCCasme3EU+Fr1uZ10lXYH4M6YYeFK6qcYv31UD+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E4i3U3hmD9y1rReymkO2jKPvQ6r3eYIa6fIhcY74hEY=;
	b=U7YA1FQPagPyRgH1l1sKuH6J77E8fNNmNWbrpKYubwt9D5dmWa9rWm0Hy5GeqcxIapPQ
	 7TiRY3o0+AIImCNuWahyf4GyOLsWoVcUgPTIwMVFR1QUvEYImVB6Eb5nIjkjn3/y7Yuf6
	 Ahzg0ZGEzghSa2oBdr+7Ni4FNjYCRPoDR2gpWtQk3NAICz0BAGgVyv9Np+QxCoBV1OF4h
	 Q/WQ7sMkkPxMvvq2Gmgdj92akyhb0CkgWyzM5nhUT9IuxoKM+cXqy1hXyqo7cxout32y6
	 ah1M640+VgtSO1zYPzpdWYBeefY527V9VeeKHlSdMRn+VO23Q4N1praFyXCDD1MO6pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnwsWrfK;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3937B606A321
	for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 15:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3937B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnwsWrfK
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso104022a91.1
        for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 07:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434315; x=1798039115; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E4i3U3hmD9y1rReymkO2jKPvQ6r3eYIa6fIhcY74hEY=;
        b=AnwsWrfKZ8RLBJnoh+5iUCyBc3iw2ZZ0kA0TCT0CkP6H3nKqHaWaKEltDP43dP3+bu
         JcQaexhHxBDYzCEEWvQjBw4eHCsYkZi4/YHKNteG9t5Cn+kN3CWTiFdzzH2rQbR/AG4t
         XKcOT17e8SK8GEwYIGDRX/wMJe9tDWIC/lZRBfA6KU/oiR1l4lIiOUMtaqWzUx8y+j6T
         M7Q/7QioYa7RslUGOji+gGomgToePdUwwBwJR+fKgVhzz8YnIa+kr5GUo5c9JfF6zkdc
         HY5NwfRfqP2qC+Dr/cxs/NJqLEVjEGWAuLwzCG9N9iDe31dTehWMHU3v5FQ0XE/lDq+q
         coSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434315; x=1798039115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E4i3U3hmD9y1rReymkO2jKPvQ6r3eYIa6fIhcY74hEY=;
        b=WQkBfcp0TLzpqUpm+CTxgEEl4CRIyuw5BdhtIwc/4NDHoCicZ5Dgjpa4R1L5v1lIa9
         Qhc5/68toaJifugHZS0IJJPtgIP2l1nvUQ+ptgYc9+X/GM9ef9gE+D6sQREllwq9xxoM
         5cbwnYlZ8DW7GpSgU6JCYYD+gYvOF2TIb7fvWefmiAcq2rdTFjfCMiqJhEOaXwkFJlxL
         T4WEZIJ0IkNBF1KSDbeiHjiFBpXTa/YpcbFt0gsRe59cWJ1Ppajx20Euv4jtKzFKgTVI
         PYAHMsol5aNg8+GBtzndow8QqHtErTMpaknAyj6cW6o/OMfHwaoQhnfuQL9Z8I69IcrG
         muQg==
X-Forwarded-Encrypted: i=1; AL+hErHKvVmKeZE3OrPv12Uw2slqrRFPU+BN0IiNDkWmCjDsWzao3RMxtdxZY1HjtizeGleCaVwoXOc=@lists.linux.dev
X-Gm-Message-State: AB4q+uERjb/EAf94pJDaEQn+31cMTlBHF9QmIP5lFoebucGqVcE5/cVU
	XirK16r73/hZtFdLK4pSzau4YMJ+JUrn2Z1VHHnrbAyKZSzHeTI0eVxx
X-Gm-Gg: AZFdTZe14uecTJpFd7RqetOto1FeU565z4K9sqHt8L9llWiLnTGLoQOGU5aDfUF3Tbc
	Mdj2g0yfn0eRo8aTheSuZG/R9YymmoiEn5SX3hYWXWCh3Hdd5c2MZtsv/orX0xB3Kgba1ihegQD
	ZJebmTN9qh2hrLWdaTy+yPJqH9WOmgzzyrApSu0HW3k33zuo1qPKxtF4+wG2yaf9BiFcHPeupYB
	e1UNXJqbgLHvf31u1XNhofaKSQKrH9XxjOeyVXsFmXOewVklmUxGq9mkLcZ0TMxNh2WzCbS9jiB
	4yIj5eNnnMthjbxlItj+0P44bLmkx8+OCc+cRWXnIUokMojgCHFSoQGWTVj3fuuF61/Zw09GyzK
	Au8F6+8yc0+XIi4teGaX6EI5DD38kOtK8bxD5LmIc+NQ4XghNsb0Ggi2jYcP19+F61bUzZ0nGr7
	bI9/a3SKot+rRCEAmy/sd2SCMSzklpDJb2eBtdIqFxmkcCzUQs4bavE7DPZVYy+sBRtdinocRSa
	Wg4Ml4Z0bMvTMY3cQTcBRC4vSFxcvQufEu27NPrAB8hQwmZGhr1M1ovSzYZgJuRkTsfSvajEQ3H
	rU2IkDyVCTcS3PGMT241xABPZzWKF/mRAz5Og+VWYbLDmvv7ZrW7fOkha5OzajdbM7OIPgxtizy
	zAHpo
X-Received: by 2002:a17:90b:1e4f:b0:3b8:7751:8e43 with SMTP id 98e67ed59e1d1-3b95e2e0fa9mr250700a91.2.1797434315008;
        Wed, 16 Dec 2026 07:18:35 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:34 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 1/4] net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
Date: Wed, 16 Dec 2026 23:18:13 +0800
Message-ID: <20261216151816.29692-2-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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

rtnl_changelink() has the request skb, but ->changelink() only gets
the device, parsed attributes and extack. Drivers that need to check
permissions in a different namespace therefore lack the request
context required by netlink_ns_capable().

Whether a change reaches a device in another namespace can depend on
driver state and the attributes being changed. For example, MACsec
only needs the extra check when a request reaches the real device.
Keep that decision in the driver and pass the request explicitly.

Add a const skb argument to ->changelink() and an skb field to
struct rtnl_newlink_params. Forward the latter where newlink calls a
changelink implementation directly. The skb is borrowed only for the
duration of the callback. In-kernel creation without a netlink
request leaves the field NULL.

This patch changes no permission checks. The affected objects and
wwan_core.o built with Clang 18 and W=1 on net with this patch alone.
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/infiniband/ulp/ipoib/ipoib_netlink.c       | 5 +++--
 drivers/net/bonding/bond_netlink.c                 | 5 +++--
 drivers/net/can/dev/netlink.c                      | 4 ++--
 drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c | 3 ++-
 drivers/net/geneve.c                               | 3 ++-
 drivers/net/ipvlan/ipvlan_main.c                   | 3 ++-
 drivers/net/macsec.c                               | 8 +++++---
 drivers/net/macvlan.c                              | 3 ++-
 drivers/net/netkit.c                               | 3 ++-
 drivers/net/vxlan/vxlan_core.c                     | 3 ++-
 include/net/rtnetlink.h                            | 5 ++++-
 net/8021q/vlan_netlink.c                           | 6 +++---
 net/bridge/br_netlink.c                            | 6 +++---
 net/core/rtnetlink.c                               | 3 ++-
 net/dsa/netlink.c                                  | 4 ++--
 net/ipv4/ip_gre.c                                  | 7 ++++---
 net/ipv4/ip_vti.c                                  | 4 ++--
 net/ipv4/ipip.c                                    | 4 ++--
 net/ipv6/ip6_gre.c                                 | 6 ++++--
 net/ipv6/ip6_tunnel.c                              | 3 ++-
 net/ipv6/ip6_vti.c                                 | 4 ++--
 net/ipv6/sit.c                                     | 3 ++-
 net/xfrm/xfrm_interface_core.c                     | 6 +++---
 23 files changed, 60 insertions(+), 41 deletions(-)

diff --git a/drivers/infiniband/ulp/ipoib/ipoib_netlink.c b/drivers/infiniband/ulp/ipoib/ipoib_netlink.c
index 53db7c8191e3..4441a065ed2a 100644
--- a/drivers/infiniband/ulp/ipoib/ipoib_netlink.c
+++ b/drivers/infiniband/ulp/ipoib/ipoib_netlink.c
@@ -68,7 +68,8 @@ static int ipoib_fill_info(struct sk_buff *skb, const struct net_device *dev)
 	return -EMSGSIZE;
 }
 
-static int ipoib_changelink(struct net_device *dev, struct nlattr *tb[],
+static int ipoib_changelink(const struct sk_buff *skb,
+			    struct net_device *dev, struct nlattr *tb[],
 			    struct nlattr *data[],
 			    struct netlink_ext_ack *extack)
 {
@@ -141,7 +142,7 @@ static int ipoib_new_child_link(struct net_device *dev,
 		return err;
 
 	if (data) {
-		err = ipoib_changelink(dev, tb, data, extack);
+		err = ipoib_changelink(params->skb, dev, tb, data, extack);
 		if (err) {
 			unregister_netdevice(dev);
 			return err;
diff --git a/drivers/net/bonding/bond_netlink.c b/drivers/net/bonding/bond_netlink.c
index a28828b6e284..21ed2ae85ffa 100644
--- a/drivers/net/bonding/bond_netlink.c
+++ b/drivers/net/bonding/bond_netlink.c
@@ -213,7 +213,8 @@ static int bond_slave_changelink(struct net_device *bond_dev,
 	return 0;
 }
 
-static int bond_changelink(struct net_device *bond_dev, struct nlattr *tb[],
+static int bond_changelink(const struct sk_buff *skb,
+			   struct net_device *bond_dev, struct nlattr *tb[],
 			   struct nlattr *data[],
 			   struct netlink_ext_ack *extack)
 {
@@ -629,7 +630,7 @@ static int bond_newlink(struct net_device *bond_dev,
 	netif_carrier_off(bond_dev);
 	bond_work_init_all(bond);
 
-	err = bond_changelink(bond_dev, tb, data, extack);
+	err = bond_changelink(params->skb, bond_dev, tb, data, extack);
 	if (err) {
 		bond_work_cancel_all(bond);
 		unregister_netdevice(bond_dev);
diff --git a/drivers/net/can/dev/netlink.c b/drivers/net/can/dev/netlink.c
index 7f597c975c6f..49ecc818918e 100644
--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -599,8 +599,8 @@ static int can_pwm_changelink(struct net_device *dev,
 	return 0;
 }
 
-static int can_changelink(struct net_device *dev, struct nlattr *tb[],
-			  struct nlattr *data[],
+static int can_changelink(const struct sk_buff *skb, struct net_device *dev,
+			  struct nlattr *tb[], struct nlattr *data[],
 			  struct netlink_ext_ack *extack)
 {
 	struct can_priv *priv = netdev_priv(dev);
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
index 61b04c6c0390..8158380e7e4d 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
@@ -296,7 +296,8 @@ static int rmnet_rtnl_validate(struct nlattr *tb[], struct nlattr *data[],
 	return 0;
 }
 
-static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
+static int rmnet_changelink(const struct sk_buff *skb,
+			    struct net_device *dev, struct nlattr *tb[],
 			    struct nlattr *data[],
 			    struct netlink_ext_ack *extack)
 {
diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 0ab729f055ea..6e924e11a422 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -2462,7 +2462,8 @@ static int geneve_newlink(struct net_device *dev,
  * We use RCU swap to update the configuration atomically, so the data path
  * (both TX and RX) can continue running without interruption or packet loss.
  */
-static int geneve_changelink(struct net_device *dev, struct nlattr *tb[],
+static int geneve_changelink(const struct sk_buff *skb,
+			     struct net_device *dev, struct nlattr *tb[],
 			     struct nlattr *data[],
 			     struct netlink_ext_ack *extack)
 {
diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 5732b167c5b3..6197d431d71e 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -496,7 +496,8 @@ static const struct ethtool_ops ipvlan_ethtool_ops = {
 	.set_msglevel	= ipvlan_ethtool_set_msglevel,
 };
 
-static int ipvlan_nl_changelink(struct net_device *dev,
+static int ipvlan_nl_changelink(const struct sk_buff *skb,
+				struct net_device *dev,
 				struct nlattr *tb[], struct nlattr *data[],
 				struct netlink_ext_ack *extack)
 {
diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
index a50266490f4a..102fb73e6b7c 100644
--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -3987,7 +3987,8 @@ static int macsec_changelink_common(struct net_device *dev,
  * from the macsec device. Require CAP_NET_ADMIN over real_dev's namespace
  * for those; local attributes of a non-offloaded device are unaffected.
  */
-static int macsec_changelink_check_netns(struct net_device *dev,
+static int macsec_changelink_check_netns(const struct sk_buff *skb,
+					 struct net_device *dev,
 					 struct nlattr *data[],
 					 struct netlink_ext_ack *extack)
 {
@@ -4008,7 +4009,8 @@ static int macsec_changelink_check_netns(struct net_device *dev,
 	return -EPERM;
 }
 
-static int macsec_changelink(struct net_device *dev, struct nlattr *tb[],
+static int macsec_changelink(const struct sk_buff *skb,
+			     struct net_device *dev, struct nlattr *tb[],
 			     struct nlattr *data[],
 			     struct netlink_ext_ack *extack)
 {
@@ -4022,7 +4024,7 @@ static int macsec_changelink(struct net_device *dev, struct nlattr *tb[],
 	if (!data)
 		return 0;
 
-	ret = macsec_changelink_check_netns(dev, data, extack);
+	ret = macsec_changelink_check_netns(skb, dev, data, extack);
 	if (ret)
 		return ret;
 
diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index 09a4283839aa..56cc0b786f9a 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -1642,7 +1642,8 @@ void macvlan_dellink(struct net_device *dev, struct list_head *head)
 }
 EXPORT_SYMBOL_GPL(macvlan_dellink);
 
-static int macvlan_changelink(struct net_device *dev,
+static int macvlan_changelink(const struct sk_buff *skb,
+			      struct net_device *dev,
 			      struct nlattr *tb[], struct nlattr *data[],
 			      struct netlink_ext_ack *extack)
 {
diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
index 82e608e733d9..074f0f3d5c1d 100644
--- a/drivers/net/netkit.c
+++ b/drivers/net/netkit.c
@@ -1085,7 +1085,8 @@ static void netkit_del_link(struct net_device *dev, struct list_head *head)
 	}
 }
 
-static int netkit_change_link(struct net_device *dev, struct nlattr *tb[],
+static int netkit_change_link(const struct sk_buff *skb,
+			      struct net_device *dev, struct nlattr *tb[],
 			      struct nlattr *data[],
 			      struct netlink_ext_ack *extack)
 {
diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37472..8b5ce7e8afeb 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -4553,7 +4553,8 @@ static int vxlan_newlink(struct net_device *dev,
 	return vxlan_dev_create(link_net, dev, &conf, extack);
 }
 
-static int vxlan_changelink(struct net_device *dev, struct nlattr *tb[],
+static int vxlan_changelink(const struct sk_buff *skb,
+			    struct net_device *dev, struct nlattr *tb[],
 			    struct nlattr *data[],
 			    struct netlink_ext_ack *extack)
 {
diff --git a/include/net/rtnetlink.h b/include/net/rtnetlink.h
index 2bff41aacc98..58fc8f60ed7e 100644
--- a/include/net/rtnetlink.h
+++ b/include/net/rtnetlink.h
@@ -72,6 +72,7 @@ static inline int rtnl_msg_family(const struct nlmsghdr *nlh)
 /**
  * struct rtnl_newlink_params - parameters of rtnl_link_ops::newlink()
  *
+ * @skb: Netlink skb of the request, NULL for in-kernel creation
  * @src_net: Source netns of rtnetlink socket
  * @link_net: Link netns by IFLA_LINK_NETNSID, NULL if not specified
  * @peer_net: Peer netns
@@ -79,6 +80,7 @@ static inline int rtnl_msg_family(const struct nlmsghdr *nlh)
  * @data: IFLA_INFO_DATA attributes
  */
 struct rtnl_newlink_params {
+	const struct sk_buff *skb;
 	struct net *src_net;
 	struct net *link_net;
 	struct net *peer_net;
@@ -162,7 +164,8 @@ struct rtnl_link_ops {
 	int			(*newlink)(struct net_device *dev,
 					   struct rtnl_newlink_params *params,
 					   struct netlink_ext_ack *extack);
-	int			(*changelink)(struct net_device *dev,
+	int			(*changelink)(const struct sk_buff *skb,
+					      struct net_device *dev,
 					      struct nlattr *tb[],
 					      struct nlattr *data[],
 					      struct netlink_ext_ack *extack);
diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
index 8c0c33cff453..033536a21f77 100644
--- a/net/8021q/vlan_netlink.c
+++ b/net/8021q/vlan_netlink.c
@@ -101,8 +101,8 @@ static int vlan_validate(struct nlattr *tb[], struct nlattr *data[],
 	return 0;
 }
 
-static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
-			   struct nlattr *data[],
+static int vlan_changelink(const struct sk_buff *skb, struct net_device *dev,
+			   struct nlattr *tb[], struct nlattr *data[],
 			   struct netlink_ext_ack *extack)
 {
 	struct ifla_vlan_flags *flags;
@@ -188,7 +188,7 @@ static int vlan_newlink(struct net_device *dev,
 	/* Note: If this initial vlan_changelink() fails, we need
 	 * to call vlan_dev_free_egress_priority() to free memory.
 	 */
-	err = vlan_changelink(dev, tb, data, extack);
+	err = vlan_changelink(params->skb, dev, tb, data, extack);
 
 	if (!err)
 		err = register_vlan_dev(dev, extack);
diff --git a/net/bridge/br_netlink.c b/net/bridge/br_netlink.c
index 79c4a54990e2..4527a5080777 100644
--- a/net/bridge/br_netlink.c
+++ b/net/bridge/br_netlink.c
@@ -1292,8 +1292,8 @@ static const struct nla_policy br_policy[IFLA_BR_MAX + 1] = {
 					      BR_STP_MODE_MAX),
 };
 
-static int br_changelink(struct net_device *brdev, struct nlattr *tb[],
-			 struct nlattr *data[],
+static int br_changelink(const struct sk_buff *skb, struct net_device *brdev,
+			 struct nlattr *tb[], struct nlattr *data[],
 			 struct netlink_ext_ack *extack)
 {
 	struct net_bridge *br = netdev_priv(brdev);
@@ -1609,7 +1609,7 @@ static int br_dev_newlink(struct net_device *dev,
 		spin_unlock_bh(&br->lock);
 	}
 
-	err = br_changelink(dev, tb, data, extack);
+	err = br_changelink(params->skb, dev, tb, data, extack);
 	if (err)
 		br_dev_delete(dev, NULL);
 
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index bdb054211c3e..4767a8775c5a 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -3899,7 +3899,7 @@ static int rtnl_changelink(const struct sk_buff *skb, struct nlmsghdr *nlh,
 		if (!ops || ops != dev->rtnl_link_ops || !ops->changelink)
 			return -EOPNOTSUPP;
 
-		err = ops->changelink(dev, tb, data, extack);
+		err = ops->changelink(skb, dev, tb, data, extack);
 		if (err < 0)
 			return err;
 
@@ -3972,6 +3972,7 @@ static int rtnl_newlink_create(struct sk_buff *skb, struct ifinfomsg *ifm,
 {
 	unsigned char name_assign_type = NET_NAME_USER;
 	struct rtnl_newlink_params params = {
+		.skb = skb,
 		.src_net = sock_net(skb->sk),
 		.link_net = link_net,
 		.peer_net = peer_net,
diff --git a/net/dsa/netlink.c b/net/dsa/netlink.c
index 1332e56349e5..d3601e824372 100644
--- a/net/dsa/netlink.c
+++ b/net/dsa/netlink.c
@@ -11,8 +11,8 @@ static const struct nla_policy dsa_policy[IFLA_DSA_MAX + 1] = {
 	[IFLA_DSA_CONDUIT]	= { .type = NLA_U32 },
 };
 
-static int dsa_changelink(struct net_device *dev, struct nlattr *tb[],
-			  struct nlattr *data[],
+static int dsa_changelink(const struct sk_buff *skb, struct net_device *dev,
+			  struct nlattr *tb[], struct nlattr *data[],
 			  struct netlink_ext_ack *extack)
 {
 	int err;
diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index 84dde2e16f18..ad0a8eb65b23 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -1454,8 +1454,8 @@ static int erspan_newlink(struct net_device *dev,
 				 fwmark);
 }
 
-static int ipgre_changelink(struct net_device *dev, struct nlattr *tb[],
-			    struct nlattr *data[],
+static int ipgre_changelink(const struct sk_buff *skb, struct net_device *dev,
+			    struct nlattr *tb[], struct nlattr *data[],
 			    struct netlink_ext_ack *extack)
 {
 	struct ip_tunnel *t = netdev_priv(dev);
@@ -1492,7 +1492,8 @@ static int ipgre_changelink(struct net_device *dev, struct nlattr *tb[],
 	return 0;
 }
 
-static int erspan_changelink(struct net_device *dev, struct nlattr *tb[],
+static int erspan_changelink(const struct sk_buff *skb,
+			     struct net_device *dev, struct nlattr *tb[],
 			     struct nlattr *data[],
 			     struct netlink_ext_ack *extack)
 {
diff --git a/net/ipv4/ip_vti.c b/net/ipv4/ip_vti.c
index c4f14d42df24..abb47913bfa6 100644
--- a/net/ipv4/ip_vti.c
+++ b/net/ipv4/ip_vti.c
@@ -588,8 +588,8 @@ static int vti_newlink(struct net_device *dev,
 				 &parms, fwmark);
 }
 
-static int vti_changelink(struct net_device *dev, struct nlattr *tb[],
-			  struct nlattr *data[],
+static int vti_changelink(const struct sk_buff *skb, struct net_device *dev,
+			  struct nlattr *tb[], struct nlattr *data[],
 			  struct netlink_ext_ack *extack)
 {
 	struct ip_tunnel *t = netdev_priv(dev);
diff --git a/net/ipv4/ipip.c b/net/ipv4/ipip.c
index 15189e1fa068..e3955e8015c1 100644
--- a/net/ipv4/ipip.c
+++ b/net/ipv4/ipip.c
@@ -495,8 +495,8 @@ static int ipip_newlink(struct net_device *dev,
 				 fwmark);
 }
 
-static int ipip_changelink(struct net_device *dev, struct nlattr *tb[],
-			   struct nlattr *data[],
+static int ipip_changelink(const struct sk_buff *skb, struct net_device *dev,
+			   struct nlattr *tb[], struct nlattr *data[],
 			   struct netlink_ext_ack *extack)
 {
 	struct ip_tunnel *t = netdev_priv(dev);
diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index d824238eb598..8fd7e98fd4b5 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -2072,7 +2072,8 @@ ip6gre_changelink_common(struct net_device *dev, struct nlattr *tb[],
 	return t;
 }
 
-static int ip6gre_changelink(struct net_device *dev, struct nlattr *tb[],
+static int ip6gre_changelink(const struct sk_buff *skb,
+			     struct net_device *dev, struct nlattr *tb[],
 			     struct nlattr *data[],
 			     struct netlink_ext_ack *extack)
 {
@@ -2336,7 +2337,8 @@ static int ip6erspan_tnl_change(struct ip6_tnl *t,
 	return 0;
 }
 
-static int ip6erspan_changelink(struct net_device *dev, struct nlattr *tb[],
+static int ip6erspan_changelink(const struct sk_buff *skb,
+				struct net_device *dev, struct nlattr *tb[],
 				struct nlattr *data[],
 				struct netlink_ext_ack *extack)
 {
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 64a184bca467..54ea3f762d80 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -2107,7 +2107,8 @@ static int ip6_tnl_newlink(struct net_device *dev,
 	return err;
 }
 
-static int ip6_tnl_changelink(struct net_device *dev, struct nlattr *tb[],
+static int ip6_tnl_changelink(const struct sk_buff *skb,
+			      struct net_device *dev, struct nlattr *tb[],
 			      struct nlattr *data[],
 			      struct netlink_ext_ack *extack)
 {
diff --git a/net/ipv6/ip6_vti.c b/net/ipv6/ip6_vti.c
index c79027839151..ff46fdae43de 100644
--- a/net/ipv6/ip6_vti.c
+++ b/net/ipv6/ip6_vti.c
@@ -1037,8 +1037,8 @@ static void vti6_dellink(struct net_device *dev, struct list_head *head)
 		unregister_netdevice_queue(dev, head);
 }
 
-static int vti6_changelink(struct net_device *dev, struct nlattr *tb[],
-			   struct nlattr *data[],
+static int vti6_changelink(const struct sk_buff *skb, struct net_device *dev,
+			   struct nlattr *tb[], struct nlattr *data[],
 			   struct netlink_ext_ack *extack)
 {
 	struct ip6_tnl *t = netdev_priv(dev);
diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
index a7ec800216ad..f5144123b6da 100644
--- a/net/ipv6/sit.c
+++ b/net/ipv6/sit.c
@@ -1748,7 +1748,8 @@ static int ipip6_newlink(struct net_device *dev,
 	return err;
 }
 
-static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
+static int ipip6_changelink(const struct sk_buff *skb,
+			    struct net_device *dev, struct nlattr *tb[],
 			    struct nlattr *data[],
 			    struct netlink_ext_ack *extack)
 {
diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..4921b40ecbcd 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -879,9 +879,9 @@ static void xfrmi_dellink(struct net_device *dev, struct list_head *head)
 	unregister_netdevice_queue(dev, head);
 }
 
-static int xfrmi_changelink(struct net_device *dev, struct nlattr *tb[],
-			   struct nlattr *data[],
-			   struct netlink_ext_ack *extack)
+static int xfrmi_changelink(const struct sk_buff *skb, struct net_device *dev,
+			    struct nlattr *tb[], struct nlattr *data[],
+			    struct netlink_ext_ack *extack)
 {
 	struct xfrm_if *xi = netdev_priv(dev);
 	struct net *net = xi->net;
