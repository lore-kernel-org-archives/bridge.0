Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585142;
	b=0zwTOEc1tQz/V1yhiAAAhenG+8pPp1taV4IdXPhUxGEkp2xuesAmgvbv8DBdyY0dRY+A
	 r7qdyrJxSZABfiBHQ4GKLScOdrK+Z2X+OHXwcaHrah+k2ZC587WI39kFU2RpYwvFobp38
	 O7B+HdQ7rCRpNd+CFkAyTDQMCFmBW+wGIUx0QexoDTmxsWmmmc3aXtlCM8TBJLeAHkIbZ
	 dZahDx0rvAe0Bi6Io7SqezobSdUfRncZyD0pVW6yAZXDbnQBwNvSdp9HTThppyUcJ3PE5
	 b3jlyR7OBs72ps2x9q2IB/cFeToSwmUL/NgMoxkiIRB0QnWL903BsZWeR5KccLWef3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1RVDUXPKrg+nrkvz7jNKcMUcaNMbMExvxGYtoDHxiS0=;
	b=Pmx2Xh4q4ma+Sc2SQZ6msyssKpZr1/tiC8/IpDl88aPLlv/z0SU8KOZnjncKrRKOsuNF
	 NzkQ+SEFDRrOiA0+NGB4NS1RihRm/rwubhufkH1BcNggjpbg/VNivlnWK+vyCfaWcgxiY
	 dCbK7MHlVcxBqYwzp4tB9VFXWXryUqca6N7tyozXbM5qwij7Z6h473NwysYNNnM6oKVZR
	 fqh/9N566xISThGXBCbqUNWgpN+JyV73fpzYcpPHHgKZih1y2/6g0fADKJpqUTAxfnUew
	 2GehsDn2j2unWfRqAtENp15ZlFfONB8Tke7ij6zTm9j9yRNLb9TZj8ngX0D5CqGGbug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vkfKHLHI;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E0F606A33E
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 09:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E0F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vkfKHLHI
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso2432553a12.3
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 01:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585140; x=1798189940; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RVDUXPKrg+nrkvz7jNKcMUcaNMbMExvxGYtoDHxiS0=;
        b=vkfKHLHIt2A1giFQB79oUw4nMqu1WHqA9Icpyr/QuSOjxvi21Pdi+vF4+IsuXkHKpW
         6q1VHFgohK+mLI/WFYHt3FwD1X2FqjkKQJ5X7sb2bKEuoBrUu3Dzw/fYeL+Z7316hS4E
         17uerXi+dhTMwF5aJpMb/f2n+j9Mwio4DTJKkMA5MOpVMUSpN5InPI6PD+B0+AqNgsnr
         KGc2rrdlTjwQOlLUzQGXClK27ZZ/0Hsj74I8lohKRDg4UlPhRA+YbRnGX/71OiK2W01P
         dUFn+14K3umy/iRWtx4D/ZxiYiO2xGT815o19Kyn3H15S4vTXrDM2gLKLSE9yoC95aVN
         DSgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585140; x=1798189940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1RVDUXPKrg+nrkvz7jNKcMUcaNMbMExvxGYtoDHxiS0=;
        b=ddzRXuR3AYI6515j6aUiNY0oTv0Pn+EyEFrznCwD83W1D9XEAt5z4HL9LsfTMHEn3+
         bsduTPqGTnZOwbxRSe9rP3b1SyIIYanG2gQ27XtS8mo2YglW0Z+cr/H7kGeUVPKdgQpK
         7hT5ZtpizLj/7v/G8gobULEu5LGjBsqILLMLxjFsnImmfXxbZ4BiXU3n5ftBE+uZ4GSW
         yWUWu4qAcbfqLfhwlIk4seKEY8vLHTSf8KSzVB5Oih3MBtNMGdQiMkQvQJ1yegT/EkgK
         Xk0/7VxqzM/JkvaZu4T0NWSOODtUXeN1gx/vYBN13Qd72qrO0Fljzvqq5OHm7HnKTIpc
         Ksog==
X-Forwarded-Encrypted: i=1; AL+hErG2g/k4WB9m01O+BFanwEipclN4EOrtfLLL5dOlKnIBAjCWcqyhJ1kixWvg4n4Sz651LVaY1qw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFDA/MRd8UwxTjVJqS/+AYd3bAlqKlRtTGmFlVgSk1BLChdfkVH
	OVV+1yd+t+KCn1V+sPGKzsBxnaLwMQeBOmRlbieGyMJmYXwLqoREqpfHnRU6UhpUng==
X-Gm-Gg: AZFdTZcmLok6UuzxPOKIf1aVVUoM3iFcjIIDXyeXTjmztZjyqwB3IfQ1njE8cjQuXZX
	qv5tgizCSt6DQXF+LR+QiyLEoJanAAPQlguCSfGAvO6rhJa07+pdIuWlLXzY2bBnyfi5uRW41jq
	0aAyYUNvTMW614D/hG2DDoTMpjKKCvYh/0XsiBbk1Ahy84k1KqvUR6vgQZIZ1SfKjIZHIfc2Zs1
	u62UGEaXe7TUB4FcKktzoH/PtHFb6T4olYaTk6h4ND90OSIldnXyI1K/dcz8uREmXhh+lOYy1hw
	Ln0JZ2YvdR1PI/XNbl2aIWaqkSWutrvjXqDJYbFs68LWVt5d1ai0V2/2w85Ba2gKToVE1PnArII
	w/ovL3TjaRq+99Wv56ZzcKmTbKJqK6PZkXFiAd2/yXsmQZxTcpVDt7dGXmpca2GeUI10kBmYUrB
	E47QLW0FaYzXT61VqBMKdj3DeVWhU3aRFe5z30eynnKfvukG4KF9Y0SqvcNU4nHIArZ8unipxg0
	crOsokazZGRn8yf4LEkU5hs6fN8GKdVGYXiTpLYA0zqiGsk+bWmFwSRL5Usw7Uv/jIk1CnWh1a+
	yW+lAsca9K7GT/WugtdnCvGQi1v9e5TfELOUQdQit1IpZdy5qwwkZlwlQKX61Z+0DBdb8bYNQCQ
	PtmprVtUOsbCiwdUjOxmdoIemHq37oxp0JnxmnzJ+Vjs3wbAUr83C7AJhQhoBqkEPs5HshEQemz
	LrDVLiVtsLH8uy7QbffTe9Uu1+56sPc2VdDDWDjdendbPtgYV3zZXlSQNYGFvM+Dqx09+frnX63
	XaVeEstGNLJhDtmbnS9CVlK9bVP5ZEbfnc1sInZrIOGdbSne6cHKAfpLetgSAXHGJHRarYBeeOh
	uWcQKVJZBG95NgXvykXkUnd1viHuYfJk/VvNuN1B3nqdflikPQCnKUrTsGszaVkiiA==
X-Received: by 2002:a05:6402:1f0b:b0:6ba:9132:8200 with SMTP id 4fb4d7f45d1cf-6cb3576d3ecmr2714480a12.29.1797585140296;
        Fri, 18 Dec 2026 01:12:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3757851a12.31.2026.12.18.01.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:19 -0800 (PST)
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
Subject: [PATCH net-next v5 1/4] net: dsa: do not run queued FDB events after the port left the bridge
Date: Fri, 18 Dec 2026 10:12:16 +0100
Message-ID: <20261218091219.1546567-2-julius@bairaktaris.de>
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

FDB events reach DSA from the atomic switchdev notifier and are handled
from dsa_owq. The work builds the dsa_db from dp->bridge, which
dsa_port_bridge_destroy() clears and frees when the port leaves the
bridge or fails to join it.

When switchdev_bridge_port_offload() fails in the FDB replay of
dsa_port_bridge_join(), because dsa_user_fdb_event() could not allocate
its work item, the entries replayed before the failure are still
queued. The rollback clears dp->bridge, and the queued work dereferences
it:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  Workqueue: dsa_ordered dsa_user_switchdev_event_work
  RIP: 0010:dsa_port_bridge_host_fdb_add+0x141/0x5c0

A bridge leave has the same problem for an event that the notifier
queues after dsa_port_pre_bridge_leave() flushed the workqueue: nothing
orders the dp->bridge check in dsa_user_fdb_event() against the clear,
and on a switch unbind the work can also run after dsa_user_destroy()
freed the port's net_device. The notifier and the taggers read
dp->bridge->dev and ->num without locks while the bridge is freed.

Clear dp->bridge, wait with synchronize_net(), flush the workqueue, and
only then drop the reference and free the bridge.

Nothing in flight can take a reference meanwhile. The refcount is only
raised in dsa_port_bridge_create(), on a bridge that
dsa_tree_bridge_find() returned, and both run in the join path under
RTNL, which dsa_port_bridge_destroy() holds too. The paths without RTNL
only read dp->bridge, and all of them are RCU readers: the switchdev
notifier is called under rcu_read_lock() by
atomic_notifier_call_chain() and by the FDB replay, and the taggers run
in the RCU sections of the transmit and receive paths.
synchronize_net() waits for them. The work a notifier queued is on
dsa_owq by then, and the flush waits for it. The cost is one expedited
RCU grace period, under RTNL, each time a port leaves a bridge.

The work reads dp->bridge once and drops the event when the port has
left; the FDB helpers take the bridge from it. The join rollback
destroys the bridge before it tells the switches that the port left, as
dsa_port_bridge_leave() does, so a dropped event programs nothing after
that. dsa_port_bridge_dev_get() and dsa_port_bridge_num_get() read the
pointer once, and dsa_port_bridge_create() publishes it with
smp_store_release(), so a reader that sees it also sees its fields. The
other readers outside RTNL only test the pointer, with READ_ONCE().

The FDB work builds its dsa_db from dp->bridge since
commit c26933639b54 ("net: dsa: request drivers to perform FDB
isolation"), and the bridge is freed under its lockless readers since
commit d3eed0e57d5d ("net: dsa: keep the bridge_dev and bridge_num as
part of the same structure").

Link: https://lore.kernel.org/all/179480421335.3136.15795220009190349154@kernel.org/ [1]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
The rollback oops was pointed out by the hosted Sashiko review of a DSA
host FDB series [1]. In QEMU with KASAN, dsa_loop given FDB operations
that take 15 ms, 40 static FDB entries to replay and the N-th
allocation of "ip link set lan1 master br0" failing for N = 1 to 150,
net oopses as above in 3 of 3 boots, and with this change in none of 4
boots. With the change, 2 to 5 host addresses per boot stay on the CPU
port after those joins (5, 4, 5 and 2 more additions than deletions).
They were added by replayed events that ran before the allocation
failed: br_switchdev_port_offload() does not undo the part of the
replay that succeeded, and this change does not alter that.

v5:
- No code change. Rebased on net-next d3b2e59b37b1; the Fixes tags are
  named in the message. The join sweep ran once more: no oops, 3 host
  addresses stay on the CPU port.
v4:
- No change; rebased on net 6902a2bb708c.
v3:
- The message says why no in-flight notification or tagger can take a
  reference to the bridge, and what the grace period costs, after Paolo
  Abeni's question on v1:
  https://lore.kernel.org/all/dfe749f5-83de-4802-bcff-7517ea6b7283@redhat.com/
- Code unchanged. Rebased on net e9d78fc6741a; the join sweep ran once
  more on it.
v2:
- The other readers of dp->bridge outside RTNL, dsa_port_to_bridge_port(),
  dsa_find_designated_bridge_port_by_vid(), dsa_default_offload_fwd_mark()
  and dsa_tag_8021q_find_port_by_vbid(), use READ_ONCE() (hosted Sashiko
  review of v1).
- The comment in dsa_port_bridge_destroy() speaks of a tagger that read
  the bridge; a tagger that reads NULL is the last patch.
v4: https://lore.kernel.org/all/20261206092438.95580-2-julius@bairaktaris.de/
v3: https://lore.kernel.org/all/20261204222045.214014-2-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-2-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/

 include/net/dsa.h   | 10 ++++++---
 net/dsa/port.c      | 50 ++++++++++++++++++++++++++++++---------------
 net/dsa/port.h      | 26 ++++++++++++-----------
 net/dsa/tag.h       |  4 ++--
 net/dsa/tag_8021q.c |  2 +-
 net/dsa/user.c      | 25 ++++++++++++++++-------
 6 files changed, 75 insertions(+), 42 deletions(-)

diff --git a/include/net/dsa.h b/include/net/dsa.h
index a81fe7ae4d182..dd41c1c04956b 100644
--- a/include/net/dsa.h
+++ b/include/net/dsa.h
@@ -762,7 +762,7 @@ static inline struct net_device *dsa_port_to_conduit(const struct dsa_port *dp)
 static inline
 struct net_device *dsa_port_to_bridge_port(const struct dsa_port *dp)
 {
-	if (!dp->bridge)
+	if (!READ_ONCE(dp->bridge))
 		return NULL;
 
 	if (dp->lag)
@@ -776,12 +776,16 @@ struct net_device *dsa_port_to_bridge_port(const struct dsa_port *dp)
 static inline struct net_device *
 dsa_port_bridge_dev_get(const struct dsa_port *dp)
 {
-	return dp->bridge ? dp->bridge->dev : NULL;
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
+
+	return bridge ? bridge->dev : NULL;
 }
 
 static inline unsigned int dsa_port_bridge_num_get(struct dsa_port *dp)
 {
-	return dp->bridge ? dp->bridge->num : 0;
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
+
+	return bridge ? bridge->num : 0;
 }
 
 static inline bool dsa_port_bridge_same(const struct dsa_port *a,
diff --git a/net/dsa/port.c b/net/dsa/port.c
index 54c9709840952..db835169186b8 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -433,7 +433,8 @@ static int dsa_port_bridge_create(struct dsa_port *dp,
 	bridge = dsa_tree_bridge_find(ds->dst, br);
 	if (bridge) {
 		refcount_inc(&bridge->refcount);
-		dp->bridge = bridge;
+		/* Read without locks, see below */
+		smp_store_release(&dp->bridge, bridge);
 		return 0;
 	}
 
@@ -453,7 +454,8 @@ static int dsa_port_bridge_create(struct dsa_port *dp,
 		return -EOPNOTSUPP;
 	}
 
-	dp->bridge = bridge;
+	/* Read without locks from the switchdev notifiers and the taggers */
+	smp_store_release(&dp->bridge, bridge);
 
 	return 0;
 }
@@ -463,7 +465,14 @@ static void dsa_port_bridge_destroy(struct dsa_port *dp,
 {
 	struct dsa_bridge *bridge = dp->bridge;
 
-	dp->bridge = NULL;
+	WRITE_ONCE(dp->bridge, NULL);
+
+	/* An FDB event from the atomic switchdev notifier that still sees the
+	 * bridge can queue work for it, and a tagger that read it can still
+	 * use it. Wait for them, then for the work they queued.
+	 */
+	synchronize_net();
+	dsa_flush_workqueue();
 
 	if (!refcount_dec_and_test(&bridge->refcount))
 		return;
@@ -534,7 +543,12 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 					&dsa_user_switchdev_blocking_notifier);
 	dsa_flush_workqueue();
 out_rollback_unbridge:
+	/* Drop the FDB events still queued from the replay before the
+	 * switches are told that the port left
+	 */
+	dsa_port_bridge_destroy(dp, br);
 	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
+	return err;
 out_rollback:
 	dsa_port_bridge_destroy(dp, br);
 	return err;
@@ -980,8 +994,8 @@ int dsa_port_mtu_change(struct dsa_port *dp, int new_mtu)
 	return dsa_port_notify(dp, DSA_NOTIFIER_MTU, &info);
 }
 
-int dsa_port_fdb_add(struct dsa_port *dp, const unsigned char *addr,
-		     u16 vid)
+int dsa_port_fdb_add(struct dsa_port *dp, const struct dsa_bridge *bridge,
+		     const unsigned char *addr, u16 vid)
 {
 	struct dsa_notifier_fdb_info info = {
 		.dp = dp,
@@ -989,7 +1003,7 @@ int dsa_port_fdb_add(struct dsa_port *dp, const unsigned char *addr,
 		.vid = vid,
 		.db = {
 			.type = DSA_DB_BRIDGE,
-			.bridge = *dp->bridge,
+			.bridge = *bridge,
 		},
 	};
 
@@ -1003,8 +1017,8 @@ int dsa_port_fdb_add(struct dsa_port *dp, const unsigned char *addr,
 	return dsa_port_notify(dp, DSA_NOTIFIER_FDB_ADD, &info);
 }
 
-int dsa_port_fdb_del(struct dsa_port *dp, const unsigned char *addr,
-		     u16 vid)
+int dsa_port_fdb_del(struct dsa_port *dp, const struct dsa_bridge *bridge,
+		     const unsigned char *addr, u16 vid)
 {
 	struct dsa_notifier_fdb_info info = {
 		.dp = dp,
@@ -1012,7 +1026,7 @@ int dsa_port_fdb_del(struct dsa_port *dp, const unsigned char *addr,
 		.vid = vid,
 		.db = {
 			.type = DSA_DB_BRIDGE,
-			.bridge = *dp->bridge,
+			.bridge = *bridge,
 		},
 	};
 
@@ -1048,12 +1062,13 @@ int dsa_port_standalone_host_fdb_add(struct dsa_port *dp,
 }
 
 int dsa_port_bridge_host_fdb_add(struct dsa_port *dp,
+				 const struct dsa_bridge *bridge,
 				 const unsigned char *addr, u16 vid)
 {
 	struct net_device *conduit = dsa_port_to_conduit(dp);
 	struct dsa_db db = {
 		.type = DSA_DB_BRIDGE,
-		.bridge = *dp->bridge,
+		.bridge = *bridge,
 	};
 	int err;
 
@@ -1099,12 +1114,13 @@ int dsa_port_standalone_host_fdb_del(struct dsa_port *dp,
 }
 
 int dsa_port_bridge_host_fdb_del(struct dsa_port *dp,
+				 const struct dsa_bridge *bridge,
 				 const unsigned char *addr, u16 vid)
 {
 	struct net_device *conduit = dsa_port_to_conduit(dp);
 	struct dsa_db db = {
 		.type = DSA_DB_BRIDGE,
-		.bridge = *dp->bridge,
+		.bridge = *bridge,
 	};
 	int err;
 
@@ -1120,8 +1136,8 @@ int dsa_port_bridge_host_fdb_del(struct dsa_port *dp,
 	return dsa_port_host_fdb_del(dp, addr, vid, db);
 }
 
-int dsa_port_lag_fdb_add(struct dsa_port *dp, const unsigned char *addr,
-			 u16 vid)
+int dsa_port_lag_fdb_add(struct dsa_port *dp, const struct dsa_bridge *bridge,
+			 const unsigned char *addr, u16 vid)
 {
 	struct dsa_notifier_lag_fdb_info info = {
 		.lag = dp->lag,
@@ -1129,7 +1145,7 @@ int dsa_port_lag_fdb_add(struct dsa_port *dp, const unsigned char *addr,
 		.vid = vid,
 		.db = {
 			.type = DSA_DB_BRIDGE,
-			.bridge = *dp->bridge,
+			.bridge = *bridge,
 		},
 	};
 
@@ -1139,8 +1155,8 @@ int dsa_port_lag_fdb_add(struct dsa_port *dp, const unsigned char *addr,
 	return dsa_port_notify(dp, DSA_NOTIFIER_LAG_FDB_ADD, &info);
 }
 
-int dsa_port_lag_fdb_del(struct dsa_port *dp, const unsigned char *addr,
-			 u16 vid)
+int dsa_port_lag_fdb_del(struct dsa_port *dp, const struct dsa_bridge *bridge,
+			 const unsigned char *addr, u16 vid)
 {
 	struct dsa_notifier_lag_fdb_info info = {
 		.lag = dp->lag,
@@ -1148,7 +1164,7 @@ int dsa_port_lag_fdb_del(struct dsa_port *dp, const unsigned char *addr,
 		.vid = vid,
 		.db = {
 			.type = DSA_DB_BRIDGE,
-			.bridge = *dp->bridge,
+			.bridge = *bridge,
 		},
 	};
 
diff --git a/net/dsa/port.h b/net/dsa/port.h
index 6bc3291573c02..e665baf7454a5 100644
--- a/net/dsa/port.h
+++ b/net/dsa/port.h
@@ -46,22 +46,24 @@ int dsa_port_mst_enable(struct dsa_port *dp, bool on,
 int dsa_port_vlan_msti(struct dsa_port *dp,
 		       const struct switchdev_vlan_msti *msti);
 int dsa_port_mtu_change(struct dsa_port *dp, int new_mtu);
-int dsa_port_fdb_add(struct dsa_port *dp, const unsigned char *addr,
-		     u16 vid);
-int dsa_port_fdb_del(struct dsa_port *dp, const unsigned char *addr,
-		     u16 vid);
+int dsa_port_fdb_add(struct dsa_port *dp, const struct dsa_bridge *bridge,
+		     const unsigned char *addr, u16 vid);
+int dsa_port_fdb_del(struct dsa_port *dp, const struct dsa_bridge *bridge,
+		     const unsigned char *addr, u16 vid);
 int dsa_port_standalone_host_fdb_add(struct dsa_port *dp,
 				     const unsigned char *addr, u16 vid);
 int dsa_port_standalone_host_fdb_del(struct dsa_port *dp,
 				     const unsigned char *addr, u16 vid);
-int dsa_port_bridge_host_fdb_add(struct dsa_port *dp, const unsigned char *addr,
-				 u16 vid);
-int dsa_port_bridge_host_fdb_del(struct dsa_port *dp, const unsigned char *addr,
-				 u16 vid);
-int dsa_port_lag_fdb_add(struct dsa_port *dp, const unsigned char *addr,
-			 u16 vid);
-int dsa_port_lag_fdb_del(struct dsa_port *dp, const unsigned char *addr,
-			 u16 vid);
+int dsa_port_bridge_host_fdb_add(struct dsa_port *dp,
+				 const struct dsa_bridge *bridge,
+				 const unsigned char *addr, u16 vid);
+int dsa_port_bridge_host_fdb_del(struct dsa_port *dp,
+				 const struct dsa_bridge *bridge,
+				 const unsigned char *addr, u16 vid);
+int dsa_port_lag_fdb_add(struct dsa_port *dp, const struct dsa_bridge *bridge,
+			 const unsigned char *addr, u16 vid);
+int dsa_port_lag_fdb_del(struct dsa_port *dp, const struct dsa_bridge *bridge,
+			 const unsigned char *addr, u16 vid);
 int dsa_port_fdb_dump(struct dsa_port *dp, dsa_fdb_dump_cb_t *cb, void *data);
 int dsa_port_mdb_add(const struct dsa_port *dp,
 		     const struct switchdev_obj_port_mdb *mdb);
diff --git a/net/dsa/tag.h b/net/dsa/tag.h
index d3a55438fc7a7..d60506de040b6 100644
--- a/net/dsa/tag.h
+++ b/net/dsa/tag.h
@@ -201,7 +201,7 @@ dsa_find_designated_bridge_port_by_vid(struct net_device *conduit, u16 vid)
 		if (dp->type != DSA_PORT_TYPE_USER)
 			continue;
 
-		if (!dp->bridge)
+		if (!READ_ONCE(dp->bridge))
 			continue;
 
 		if (dp->stp_state != BR_STATE_LEARNING &&
@@ -238,7 +238,7 @@ static inline void dsa_default_offload_fwd_mark(struct sk_buff *skb)
 {
 	struct dsa_port *dp = dsa_user_to_port(skb->dev);
 
-	skb->offload_fwd_mark = !!(dp->bridge);
+	skb->offload_fwd_mark = !!READ_ONCE(dp->bridge);
 }
 
 /* All link-local groups, 01:80:C2:00:00:00 to :0F */
diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e602465..de7e24f755055 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -482,7 +482,7 @@ dsa_tag_8021q_find_port_by_vbid(struct net_device *conduit, int vbid)
 		return NULL;
 
 	dsa_tree_for_each_user_port(dp, dst) {
-		if (!dp->bridge)
+		if (!READ_ONCE(dp->bridge))
 			continue;
 
 		if (dp->stp_state != BR_STATE_LEARNING &&
diff --git a/net/dsa/user.c b/net/dsa/user.c
index 041f9060c8ef0..81f0d3901209f 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -3646,6 +3646,7 @@ static void dsa_user_switchdev_event_work(struct work_struct *work)
 	const unsigned char *addr = switchdev_work->addr;
 	struct net_device *dev = switchdev_work->dev;
 	u16 vid = switchdev_work->vid;
+	const struct dsa_bridge *bridge;
 	struct dsa_switch *ds;
 	struct dsa_port *dp;
 	int err;
@@ -3653,14 +3654,22 @@ static void dsa_user_switchdev_event_work(struct work_struct *work)
 	dp = dsa_user_to_port(dev);
 	ds = dp->ds;
 
+	/* Gone if the port left the bridge after the event was queued:
+	 * dsa_port_bridge_destroy() clears it before it flushes the workqueue
+	 */
+	bridge = READ_ONCE(dp->bridge);
+	if (!bridge)
+		goto out;
+
 	switch (switchdev_work->event) {
 	case SWITCHDEV_FDB_ADD_TO_DEVICE:
 		if (switchdev_work->host_addr)
-			err = dsa_port_bridge_host_fdb_add(dp, addr, vid);
+			err = dsa_port_bridge_host_fdb_add(dp, bridge, addr,
+							   vid);
 		else if (dp->lag)
-			err = dsa_port_lag_fdb_add(dp, addr, vid);
+			err = dsa_port_lag_fdb_add(dp, bridge, addr, vid);
 		else
-			err = dsa_port_fdb_add(dp, addr, vid);
+			err = dsa_port_fdb_add(dp, bridge, addr, vid);
 		if (err) {
 			dev_err(ds->dev,
 				"port %d failed to add %pM vid %d to fdb: %d\n",
@@ -3672,11 +3681,12 @@ static void dsa_user_switchdev_event_work(struct work_struct *work)
 
 	case SWITCHDEV_FDB_DEL_TO_DEVICE:
 		if (switchdev_work->host_addr)
-			err = dsa_port_bridge_host_fdb_del(dp, addr, vid);
+			err = dsa_port_bridge_host_fdb_del(dp, bridge, addr,
+							   vid);
 		else if (dp->lag)
-			err = dsa_port_lag_fdb_del(dp, addr, vid);
+			err = dsa_port_lag_fdb_del(dp, bridge, addr, vid);
 		else
-			err = dsa_port_fdb_del(dp, addr, vid);
+			err = dsa_port_fdb_del(dp, bridge, addr, vid);
 		if (err) {
 			dev_err(ds->dev,
 				"port %d failed to delete %pM vid %d from fdb: %d\n",
@@ -3686,6 +3696,7 @@ static void dsa_user_switchdev_event_work(struct work_struct *work)
 		break;
 	}
 
+out:
 	kfree(switchdev_work);
 }
 
@@ -3718,7 +3729,7 @@ static int dsa_user_fdb_event(struct net_device *dev,
 	if (ctx && ctx != dp)
 		return 0;
 
-	if (!dp->bridge)
+	if (!READ_ONCE(dp->bridge))
 		return 0;
 
 	if (switchdev_fdb_is_dynamically_learned(fdb_info)) {
-- 
2.53.0

