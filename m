Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479498;
	b=NzU2mf5uM0aYmmIBQC+VBO+GfSME4rXaTyftNDWy0Kio+kwaCnAPJnHs7GFPWpA5mfcc
	 Y3WrubfegARVUFFONWIf2l3IzKMGlqm9FD0vNfOITaSHnoW88JXkKN6k8KFcTt6e5h2cD
	 3tJcN7sQ8WrTXRrQkkvjvYrwhFxHtMdJqwMlSe+sURekyt2tbFIheI+leT0wmX44kEQri
	 I20+Uwkij9XsJdigpZkuHvmPc19pPyA4QMv7PerfrTK0cK0DX+3GqbYIZildHex0vHrcS
	 tr9Pl2DL07KbhOvgcQVRwJeHHNrD3MslXl6KhVFNfx0dXQCkfJMbmuy8YaN6i+6O8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8SgH9VNPHydCLZk0erEQX+pHrji/sTFyJT0ppYRt5lI=;
	b=WgUe+jMwFBeczdkZKaRBqDHNLOTMmGxBo7TQkuKEwMZpLprkgLEaBYAeEJBVcf1b/RPm
	 vr6fHlh42OJWSQ6qXxeTggnGV+8e0Jxyjk/EKVc1Lus2vhqRmVbJB/X++zXndQ5uN12Mm
	 mGFeEVMCScDGxVuFRhNtN8Zc7uxeKcUh1j8ja8SnhkuTfai7BwdbPcvncoLIvYqmzVJSZ
	 rrJhEevMyuFeeurfBfvNOEhkZEI2G+NeldgIkOho1zHv9ymuVlHOAoXEVP7+fE3GVBMhN
	 G+8PUFXwVK4nyPNXaX+8TRB0u+HS+aHdEzERut1JIfuegk91UdoDdLNOmo6/cV5jwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="xAx/hvH8";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0CA606A685
	for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 17:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0CA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xAx/hvH8
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so7244429a12.0
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 09:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479496; x=1799084296; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8SgH9VNPHydCLZk0erEQX+pHrji/sTFyJT0ppYRt5lI=;
        b=xAx/hvH8HuM1bJrldbwwtqKrXTywHOQm2egtEc8LBznbh+jW6mQKlGIt+7mu+SWZMZ
         6tS2aXne3HjqT+Xjf4b2Xv7yMqw1nl6Zcl9/6ArfZ3W3GJ319eXJvxsVeMsFfd8ngvv+
         ddUpRO/o8MwdWWJjwBZMPI3N+sChvhmFicf0hjMzTP3EI7LFNPJacADYODaCJ4ORC+6N
         95TtnCWNj9tKHo1DNf7iiaNa9MYsqH1qeGOndOdNQOEwpMqe641y6oLyycAnGnUfqSCW
         45UNWjf2IEDaggi6GO7pEJo43NiQkdSga8hnk+iemGY/OdwcABYYdnJx7+I3bT7EjPja
         LgGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479496; x=1799084296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8SgH9VNPHydCLZk0erEQX+pHrji/sTFyJT0ppYRt5lI=;
        b=M1nIEjdObGrscGdB6Y7cqPIGWiE7vtchs8XGzjkpKP/A5NT7UKh/37Kosg8uCB7gkc
         PsuutUoaNGUNqXULAIr6+jEzaFFjZBoGvc2KlBjJ5sNUZkRhQodEhDQG11khFCle16Rp
         v7tY+3qVflVJr9xeLTbFW+mRBZrYEsW6X19PCfb04R6Y7mAfesfH0hVug03/xW1Ycq/9
         P6S0N6SuLek1WyWG+gf76C+ArpAlR2S6B7nJeJfUUQZD9lpM4kzDTJeFPYrLa2baIeC6
         sYnreLH47CgfGgB5+wTZ37Ap5zn9N6P3LkCNOAM/Q7+oTSej/7oqUYVvifhe79qB/UlU
         w+Bw==
X-Forwarded-Encrypted: i=1; AL+hErFSpgw3puMz8QRjoEjBROwLRhhdCh2KzMKkei7b0BGdIHcUdkmXtLciF4ez03+W4KULPcEhL2Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uEOnoJQvKJcv2swAB3mwZ0O07AeIK3kqHDmXw5CKo3WxNab7ntp
	gpAhTk70l+xVzlQVTBsljGzHLB3vtQcvqkjyDvMLRkApVntlUgS1ZRUkfMj2rt2sqA==
X-Gm-Gg: AZFdTZc4x+fEDzam+jPjjMQLvdqaug+zEC/goHNMLVx95ZXVoHxVC8lvBpke6R7HK+5
	K5VXdij3GLbcsiBpW+PTVSE6mKJz1jMPMZwCcmUVdfjVjmkvy95P+adytEIoiNIPXrj2cFVCzvl
	VisZ5EWsoLVh4NIWRB8v7XGSCVAQ/wmJPrKP6LLD4N7XLDqFphHhcChvEkxiUHJDCg6Zn+zY5hr
	w3N+AweFJXZ5S/dRdX96XHx/1gERy+UpoN4IruCO3licsxi3xMMmstAE7QqWOdCz0ukhdRya0F6
	jIQf61lbrAf/iiQAQVUEyFhXnMOwyUpstEXf++Swk/YJf0CCv9teNNbp7Wj9teY3qOe1uuquuXH
	hBaUJHuGzIJhr0g7manNR0l+6Zp8nGiI7VxtSH5OgjalSgzNpHkofozUlVuKnpkdTS6DGKjOwni
	i3Zf71vV6mvKrU2s1ugU8OYH0MI7ju8FLL4lw3tlhbWhpaF1c+GpRCKPP5VvAgredjqPyfH29BQ
	As4mlUXJ/dURQxQAF/+y56jCj9s4I/ZwpQDOu1baceALtjHyi+fuSN/n1u+FYIotJiKO4Mk0WnH
	1K0hJc/xgvJgfw7+HRABrqqVxetj3AEAO4sCvaBlgUVBKg1I+w5MxGnIq1cWkZyxLTIvmmjFcVv
	EGsd41xuYPT4dEczzMpHmiexgTZvX+184vMg9YmRp/mnyNI7DsmxR59+/30Lkmofb6bZu8oRK7A
	Pp1LYyRAbs5Qm/UzDm0hNlsTQnvHXleD6LthYcLkSISuTJuRBbcPYMJ84dh2qOpZgXDIpWlow0h
	T+zJzsjhoSgUh+j3MAOHAc4oU5OhBIpD3m1thDDWPK9/hNv3INtGar6Sqb6ObMdtCZIeR2XP5Qo
	XFcywsu/wQ54e+gzg5fWyJXP351tQWKBFHj32RpWiituoBRSL+cJbYjsONfPwUwpbF27wjCBkdp
	cV24i+lc=
X-Received: by 2002:a05:6402:28cd:b0:6dc:14be:dad2 with SMTP id 4fb4d7f45d1cf-6dc14bede55mr2395967a12.23.1798479495897;
        Mon, 28 Dec 2026 09:38:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm6492147a12.7.2026.12.28.09.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:38:14 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH nf v4 1/2] netfilter: flowtable: leave the untagged pvid of a bridge port out of the flow
Date: Mon, 28 Dec 2026 18:38:10 +0100
Message-ID: <20261228173811.3078484-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228173811.3078484-1-julius@bairaktaris.de>
References: <20261228173811.3078484-1-julius@bairaktaris.de>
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

On a router with its LAN address on a VLAN device of a VLAN-filtering
bridge, over switch ports that send this VLAN untagged, TCP connections
stall once the software flowtable takes them: the replies leave the port
with a VLAN tag.

For a VLAN that the switch handles, the bridge reports
DEV_PATH_BR_VLAN_UNTAG_HW. The flow keeps the VLAN then, to match the
frames of a switch that adds the tag towards the CPU, and the transmit
path pushes every VLAN of the flow. If the switch does not add the tag,
the frames from the LAN do not match the flow either.

Leave the VLAN out of the flow, as for DEV_PATH_BR_VLAN_UNTAG. In the
lookup, ignore the tag if it is the untagged PVID of the bridge port: the
bridge puts a frame with that tag and one without it into the same VLAN.
untag_vlan_aware_bridge_pvid does not tell which switches add the tag:
mv88e6xxx does not set it, and dsa_rcv_ll() adds a tag only to frames
that came in tagged.

Any other VLAN that the port sends untagged is not offloaded, because an
untagged frame from the port is not in it. The same goes for a flow with
an inner VLAN tag, if a frame with only that tag belongs to another VLAN
of the bridge or to a VLAN device on the port. Both apply to software
ports as well, and to an address on the bridge itself
(DEV_PATH_BR_VLAN_KEEP), where the VLAN is the PVID of the bridge. The
lookup keeps the tag of the PVID if another tag follows or if the port
has a VLAN device for it.

The lookup asks the bridge once per tagged frame from a bridge port,
through the new br_vlan_is_untagged_pvid_rcu(). One netlink request can
change both the PVID and the untagged flag, so __vlan_flags_update() now
orders the two writes.

Nothing sets ingress_vlans any more: remove it and in_vlan_ingress. The
hardware rules do not change, they skipped these VLANs. With VLAN
filtering, the flowtable now needs the bridge: it cannot be built in when
the bridge is a module, and loading it loads the bridge.

Seen on a D-Link DGS-1210-10P with OpenWrt and kernel 7.3.7, whose switch
driver is not in mainline: connections stop after 10 to 25 packets, and a
capture on the port shows the replies with an 802.1Q header. With the
first version of this patch, the connections run there and the captured
replies are untagged. Confirmed without that driver in QEMU, with
dsa_loop changed to use the mtk tag and a model of the switch behind it.
This version was tested in QEMU, with that setup and nft_flowtable.sh.

Fixes: 26267bf9bb57 ("netfilter: flowtable: bridge vlan hardware offload and switchdev")
Fixes: c653d5a78f34 ("netfilter: flowtable: inline vlan encapsulation in xmit path")
Link: https://github.com/openwrt/openwrt/issues/27001
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
nf_br_utils_hook from Pablo's roaming patch would avoid the dependency on
the bridge module, but it is not in nf:
https://lore.kernel.org/netfilter-devel/20261014210256.1573072-1-pablo@netfilter.org/

 include/linux/if_bridge.h             |  8 +++++
 include/net/netfilter/nf_flow_table.h | 17 +++++++---
 net/bridge/br_vlan.c                  | 49 +++++++++++++++++++++++----
 net/netfilter/Kconfig                 |  1 +
 net/netfilter/nf_flow_table_core.c    |  2 --
 net/netfilter/nf_flow_table_ip.c      | 28 +++++++++++++--
 net/netfilter/nf_flow_table_offload.c | 10 ++----
 net/netfilter/nf_flow_table_path.c    | 46 ++++++++++++++++++++-----
 8 files changed, 130 insertions(+), 31 deletions(-)

diff --git a/include/linux/if_bridge.h b/include/linux/if_bridge.h
index 75673b8bffcb8..5c5fc35bbf9be 100644
--- a/include/linux/if_bridge.h
+++ b/include/linux/if_bridge.h
@@ -148,6 +148,8 @@ int br_vlan_get_info(const struct net_device *dev, u16 vid,
 		     struct bridge_vlan_info *p_vinfo);
 int br_vlan_get_info_rcu(const struct net_device *dev, u16 vid,
 			 struct bridge_vlan_info *p_vinfo);
+bool br_vlan_is_untagged_pvid_rcu(const struct net_device *dev, __be16 proto,
+				  u16 vid);
 bool br_mst_enabled(const struct net_device *dev);
 int br_mst_get_info(const struct net_device *dev, u16 msti, unsigned long *vids);
 int br_mst_get_state(const struct net_device *dev, u16 msti, u8 *state);
@@ -184,6 +186,12 @@ static inline int br_vlan_get_info_rcu(const struct net_device *dev, u16 vid,
 	return -EINVAL;
 }
 
+static inline bool br_vlan_is_untagged_pvid_rcu(const struct net_device *dev,
+						__be16 proto, u16 vid)
+{
+	return false;
+}
+
 static inline bool br_mst_enabled(const struct net_device *dev)
 {
 	return false;
diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 7cdd8f7256ba3..0c3d38f52cfeb 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -3,6 +3,7 @@
 
 #include <linux/in.h>
 #include <linux/in6.h>
+#include <linux/if_vlan.h>
 #include <linux/netdevice.h>
 #include <linux/rhashtable-types.h>
 #include <linux/rcupdate.h>
@@ -153,8 +154,7 @@ struct flow_offload_tuple {
 					xmit_type:3,
 					encap_num:2,
 					needs_gso_segment:1,
-					tun_num:2,
-					in_vlan_ingress:2;
+					tun_num:2;
 	u16				mtu;
 	u32				dst_cookie;
 	struct dst_entry		*dst_cache;
@@ -223,8 +223,7 @@ struct nf_flow_route {
 			} encap[NF_FLOW_TABLE_ENCAP_MAX];
 			struct flow_offload_tunnel tun;
 			u8			num_encaps:2,
-						num_tuns:2,
-						ingress_vlans:2;
+						num_tuns:2;
 		} in;
 		struct {
 			u32			ifindex;
@@ -413,6 +412,16 @@ static inline bool nf_flow_pppoe_proto(struct sk_buff *skb, __be16 *inner_proto)
 	return true;
 }
 
+/* A vlan device on a bridge port takes its frames before the bridge does. */
+static inline bool nf_flow_vlan_dev_on_port(struct net_device *port,
+					    __be16 proto, u16 vid)
+{
+	struct net_device *vdev = __vlan_find_dev_deep_rcu(port, proto, vid);
+
+	/* __vlan_find_dev_deep_rcu() also looks at the bridge */
+	return vdev && dev_get_iflink(vdev) == port->ifindex;
+}
+
 #define NF_FLOW_TABLE_STAT_INC(net, count) __this_cpu_inc((net)->ft.stat->count)
 #define NF_FLOW_TABLE_STAT_DEC(net, count) __this_cpu_dec((net)->ft.stat->count)
 #define NF_FLOW_TABLE_STAT_INC_ATOMIC(net, count)	\
diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index f88b8c0d4da01..b4215e87cc368 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -60,18 +60,21 @@ static bool __vlan_flags_update(struct net_bridge_vlan *v, u16 flags,
 	if (!commit)
 		goto out;
 
-	if (flags & BRIDGE_VLAN_INFO_PVID) {
-		if (pvid != v)
-			RCU_INIT_POINTER(vg->pvid, v);
-	} else if (pvid == v) {
+	if (pvid == v && !(flags & BRIDGE_VLAN_INFO_PVID))
 		RCU_INIT_POINTER(vg->pvid, NULL);
-	}
 
 	if (flags & BRIDGE_VLAN_INFO_UNTAGGED)
 		vlan_flags |= BRIDGE_VLAN_INFO_UNTAGGED;
 	else
 		vlan_flags &= ~BRIDGE_VLAN_INFO_UNTAGGED;
-	WRITE_ONCE(v->flags, vlan_flags);
+
+	/* v leaves the pvid before its flags change and becomes the pvid after
+	 * that, for br_vlan_is_untagged_pvid_rcu().
+	 */
+	smp_store_release(&v->flags, vlan_flags);
+
+	if (pvid != v && (flags & BRIDGE_VLAN_INFO_PVID))
+		rcu_assign_pointer(vg->pvid, v);
 
 out:
 	return change;
@@ -1593,6 +1596,40 @@ int br_vlan_get_info_rcu(const struct net_device *dev, u16 vid,
 }
 EXPORT_SYMBOL_GPL(br_vlan_get_info_rcu);
 
+/**
+ * br_vlan_is_untagged_pvid_rcu - check for the untagged pvid of a bridge port
+ * @dev: bridge port
+ * @proto: vlan protocol
+ * @vid: vlan id
+ *
+ * Return: true if @dev is a port of a vlan filtering bridge with vlan protocol
+ * @proto, @vid is the pvid of the port and the port sends it untagged.
+ */
+bool br_vlan_is_untagged_pvid_rcu(const struct net_device *dev, __be16 proto,
+				  u16 vid)
+{
+	const struct net_bridge_vlan_group *vg;
+	const struct net_bridge_vlan *v;
+	const struct net_bridge_port *p;
+
+	p = br_port_get_check_rcu(dev);
+	if (!p || !br_opt_get(p->br, BROPT_VLAN_ENABLED) ||
+	    p->br->vlan_proto != proto)
+		return false;
+
+	vg = nbp_vlan_group_rcu(p);
+	v = vg ? rcu_dereference(vg->pvid) : NULL;
+	if (!v || v->vid != vid)
+		return false;
+
+	/* pairs with __vlan_flags_update() */
+	if (!(smp_load_acquire(&v->flags) & BRIDGE_VLAN_INFO_UNTAGGED))
+		return false;
+
+	return v == rcu_access_pointer(vg->pvid);
+}
+EXPORT_SYMBOL_GPL(br_vlan_is_untagged_pvid_rcu);
+
 static int br_vlan_is_bind_vlan_dev(const struct net_device *dev)
 {
 	return is_vlan_dev(dev) &&
diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
index 09874c26fd135..950facb870774 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -710,6 +710,7 @@ config NF_FLOW_TABLE_INET
 
 config NF_FLOW_TABLE
 	tristate "Netfilter flow table module"
+	depends on BRIDGE || !BRIDGE_VLAN_FILTERING
 	depends on NETFILTER_INGRESS
 	depends on NF_CONNTRACK
 	depends on NF_TABLES
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 6fe49199b2c22..13463f7cd27f3 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -115,8 +115,6 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 	for (i = route->tuple[dir].in.num_encaps - 1; i >= 0; i--) {
 		flow_tuple->encap[j].id = route->tuple[dir].in.encap[i].id;
 		flow_tuple->encap[j].proto = route->tuple[dir].in.encap[i].proto;
-		if (route->tuple[dir].in.ingress_vlans & BIT(i))
-			flow_tuple->in_vlan_ingress |= BIT(j);
 		j++;
 	}
 
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index f120de02e6f5b..b1e33083a7e46 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -8,6 +8,7 @@
 #include <linux/ipv6.h>
 #include <linux/netdevice.h>
 #include <linux/if_ether.h>
+#include <linux/if_bridge.h>
 #include <linux/if_vlan.h>
 #include <net/gre.h>
 #include <net/gso.h>
@@ -156,8 +157,22 @@ struct nf_flowtable_ctx {
 		/* IP tunnel protocol */
 		u8 inner_proto;
 	} tun;
+	bool			br_pvid;
 };
 
+/* The flow does not carry the untagged pvid of a bridge port, but a switch may
+ * add it to the frames it hands to the cpu.
+ */
+static bool nf_flow_br_pvid_untagged(const struct sk_buff *skb)
+{
+	u16 vid = skb_vlan_tag_get_id(skb);
+
+	return netif_is_bridge_port(skb->dev) &&
+	       skb->protocol != htons(ETH_P_8021Q) &&
+	       br_vlan_is_untagged_pvid_rcu(skb->dev, skb->vlan_proto, vid) &&
+	       !nf_flow_vlan_dev_on_port(skb->dev, skb->vlan_proto, vid);
+}
+
 static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 				struct sk_buff *skb,
 				struct flow_offload_tuple *tuple)
@@ -170,9 +185,13 @@ static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 	int i = 0;
 
 	if (skb_vlan_tag_present(skb)) {
-		tuple->encap[i].id = skb_vlan_tag_get_id(skb);
-		tuple->encap[i].proto = skb->vlan_proto;
-		i++;
+		if (nf_flow_br_pvid_untagged(skb)) {
+			ctx->br_pvid = true;
+		} else {
+			tuple->encap[i].id = skb_vlan_tag_get_id(skb);
+			tuple->encap[i].proto = skb->vlan_proto;
+			i++;
+		}
 	}
 	switch (skb->protocol) {
 	case htons(ETH_P_8021Q):
@@ -435,6 +454,9 @@ static void nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
 	struct vlan_hdr *vlan_hdr;
 	int i;
 
+	if (ctx->br_pvid)
+		__vlan_hwaccel_clear_tag(skb);
+
 	for (i = 0; i < tuplehash->tuple.encap_num; i++) {
 		if (skb_vlan_tag_present(skb)) {
 			__vlan_hwaccel_clear_tag(skb);
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4279511c897bc..c146971dc8676 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -120,7 +120,7 @@ static int nf_flow_rule_match(struct nf_flow_match *match,
 
 	mask->meta.ingress_ifindex = 0xffffffff;
 
-	if (tuple->encap_num > 0 && !(tuple->in_vlan_ingress & BIT(0)) &&
+	if (tuple->encap_num > 0 &&
 	    tuple->encap[0].proto == htons(ETH_P_8021Q)) {
 		NF_FLOW_DISSECTOR(match, FLOW_DISSECTOR_KEY_VLAN, vlan);
 		nf_flow_rule_vlan_match(&key->vlan, &mask->vlan,
@@ -129,7 +129,7 @@ static int nf_flow_rule_match(struct nf_flow_match *match,
 		vlan_encap = true;
 	}
 
-	if (tuple->encap_num > 1 && !(tuple->in_vlan_ingress & BIT(1)) &&
+	if (tuple->encap_num > 1 &&
 	    tuple->encap[1].proto == htons(ETH_P_8021Q)) {
 		if (vlan_encap) {
 			NF_FLOW_DISSECTOR(match, FLOW_DISSECTOR_KEY_CVLAN,
@@ -701,9 +701,6 @@ nf_flow_rule_route_common(struct net *net, const struct flow_offload *flow,
 	for (i = 0; i < tuple->encap_num; i++) {
 		struct flow_action_entry *entry;
 
-		if (tuple->in_vlan_ingress & BIT(i))
-			continue;
-
 		if (tuple->encap[i].proto == htons(ETH_P_8021Q)) {
 			entry = flow_action_entry_next(flow_rule);
 			if (!entry)
@@ -717,9 +714,6 @@ nf_flow_rule_route_common(struct net *net, const struct flow_offload *flow,
 	for (i = 0; i < other_tuple->encap_num; i++) {
 		struct flow_action_entry *entry;
 
-		if (other_tuple->in_vlan_ingress & BIT(i))
-			continue;
-
 		entry = flow_action_entry_next(flow_rule);
 		if (!entry)
 			return -1;
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 4ca6e09c7f8e8..567b7a682bd46 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -3,6 +3,8 @@
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/etherdevice.h>
+#include <linux/if_bridge.h>
+#include <linux/if_vlan.h>
 #include <linux/netlink.h>
 #include <linux/netfilter.h>
 #include <linux/spinlock.h>
@@ -92,7 +94,6 @@ struct nft_forward_info {
 	struct flow_offload_tunnel tun;
 	struct dst_entry *tun_dst;
 	u8 num_tuns;
-	u8 ingress_vlans;
 	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
 	bool needs_gso_segment;
@@ -102,6 +103,28 @@ struct nft_forward_info {
 static bool nft_flowtable_find_dev(const struct net_device *dev,
 				   struct nft_flowtable *ft);
 
+/* The flow does not carry this vlan: the bridge has to put a frame that comes
+ * from the port without it, or with only the inner tag, into the same vlan.
+ */
+static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
+				     const struct nft_forward_info *info, int i)
+{
+	struct net_device *port = (struct net_device *)stack->path[i + 1].dev;
+	const struct net_device_path *path = &stack->path[i];
+	const struct id *inner;
+
+	if (info->num_encaps > 0) {
+		inner = &info->encap[info->num_encaps - 1];
+		if (inner->proto == path->bridge.vlan_proto ||
+		    (eth_type_vlan(inner->proto) &&
+		     nf_flow_vlan_dev_on_port(port, inner->proto, inner->id)))
+			return false;
+	}
+
+	return br_vlan_is_untagged_pvid_rcu(port, path->bridge.vlan_proto,
+					    path->bridge.vlan_id);
+}
+
 static int nft_dev_path_info(struct net_device_path_stack *stack,
 			     struct nft_forward_info *info,
 			     unsigned char *ha, struct nft_flowtable *ft)
@@ -166,12 +189,6 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
 
 			switch (path->bridge.vlan_mode) {
-			case DEV_PATH_BR_VLAN_UNTAG_HW:
-				if (info->num_encaps == 0)
-					goto err_out;
-
-				info->ingress_vlans |= BIT(info->num_encaps - 1);
-				break;
 			case DEV_PATH_BR_VLAN_TAG:
 				if (info->num_encaps >= NF_FLOW_TABLE_ENCAP_MAX)
 					goto err_out;
@@ -180,13 +197,27 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->encap[info->num_encaps].proto = path->bridge.vlan_proto;
 				info->num_encaps++;
 				break;
+			case DEV_PATH_BR_VLAN_UNTAG_HW:
 			case DEV_PATH_BR_VLAN_UNTAG:
 				if (info->num_encaps == 0)
 					goto err_out;
 
 				info->num_encaps--;
+				if (!nft_dev_br_pvid_untagged(stack, info, i))
+					goto err_out;
 				break;
 			case DEV_PATH_BR_VLAN_KEEP:
+				/* No vlan filtering, or the port sends the vlan
+				 * tagged and the flow carries it.
+				 */
+				if (!path->bridge.vlan_proto ||
+				    (info->num_encaps > 0 &&
+				     info->encap[info->num_encaps - 1].proto ==
+				     path->bridge.vlan_proto))
+					break;
+
+				if (!nft_dev_br_pvid_untagged(stack, info, i))
+					goto err_out;
 				break;
 			}
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
@@ -262,7 +293,6 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	}
 
 	route->tuple[!dir].in.num_encaps = info.num_encaps;
-	route->tuple[!dir].in.ingress_vlans = info.ingress_vlans;
 
 	if (info.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT) {
 		memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
-- 
2.53.0

