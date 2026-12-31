Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731495;
	b=iBhF2eNJFkvNEj2a1yxNcaY6iHKLl+fY3TCFxI9F3rybV/3p4GQ5/uJYTJzTdqXZrOCr
	 hbHqWexvis6/mYWW1OHoDTGFklzrYhhTUhxTVCT3WEXFniszmakbeeNG9rhbsN6O8LF4G
	 hcA4m0r0KmfHJaaC+nPXmUv4zSnnJxKyX6viXYi4ixpsu2wn2w344+m+qXkCvTPidBAon
	 HdmOMimKHJ4RcC0YeQLF0PnsB1QCZnUU2t3w697j2kyflIkRI/k+nABM/Y1MjwNC9VSpM
	 NYYQxVXVt2fgx4bR/8uBPEjUip31j3kN+Hv41SwQccjI58rxFC2xT0sPuZ3TI9qxglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
	b=iKc6XysE0hvf1kPQU+X1/s1jPjWdQZ2YTp8KzdcXg5zy6D7HL4RAXtODuiop/4ooMbCk
	 B7+ueG+JOLeDP4Piy43eWZO1Wz/MUToIjztrPgBQcCDWtf9qsfqC1ikXWuT1wQ6r9cERZ
	 zFXpzGAcwM2dgkSdhIZyDbJC3j3R7q3yTrATO9EXZxhF/klZFYMRzhsz3euGBU6ecMI+0
	 Uu/DT43S6dyVh8XooDBnfQxHhw/jyI0PedRPGrnzcj/hiwvG7wsZudg2asYpFFX/HqNzy
	 gATA2yWkZYy0A+Yc9JyGAnpL8W2YRy/Eg4BWHhF4odvBclYgUNp2TdDiSXqd3revZEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWwIKj+2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57ECF606A693
	for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 15:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57ECF606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWwIKj+2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4866127f8f.1
        for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 07:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798731493; x=1799336293; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
        b=cWwIKj+2zZwFSWsoIWW3/v0YjN0VerVQFnjp7sHYjoOAZYZpNgK0mPZVlSL7Ka3SIQ
         b/rdXS1276+KcaQZrKU+N4K0nPFUgwRwNjemZVK7kwGc10ab3BU8CHXhWQZbVDYcPmVm
         VjbTWgiFS8RG/aqdrsxBX2BBVSSxZLV4XcpTU9nrb57a2Aass51gN8pL8kFqLedus9td
         mLCeXLDnYxhhZYyZgVBz/XwMAOfIPg0UK/36lqR2WZhRUYa+WKJTUwReiAfdk4CsmeNB
         M5RxbmvYzzvIlH8VtEi+eAdwODMmuA7c7PbXit9hZ1eMlEvT5v7AxWIy+LLwgBO1PNBT
         bQHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731493; x=1799336293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
        b=J95juM4qNJyo3Kq3feXoQrD1jFEMiqStmbJ0AjnTnjSTrAvUsST0iQxghhSq2QLzr7
         WZX2GsmMDD4YzZoz5++y5uS10Ti6LO/iZcDzIMS3kPae8HKbvb0Ebh+DVX7sILHh/RBy
         ukQU8yrIrOjvrrRqYY1LnGbReDdD16uOk2vrWo8wOq8auXOKeD0bVrFazLiEwp6+viU6
         2kDmx5NFH3ridNrbcdhgVO3f+p2e68VGg/hxVs7kW13zltsON5Vg/QQHgasoM2KUIDzS
         YY57hA/Au8aL30lRveyV6pTkT8ViJ0F7Dyo1wgLYatjmdMic81GoAYppNjdf0jEsd7DM
         h/DA==
X-Forwarded-Encrypted: i=1; AL+hErEvwVF0G2XuT4cVeTlC/8nU773oExaxnl1M2gP0IG9K19oPB46qWcku5hmL04tvzqe55Rh2bqw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEEFM7CqpGCckFfaIWlpCvF1adTKc+dnkNeAwG9Dnem02lvbXyK
	wPaF5VOcXn8dDF6JHQMdh/U7hhRvK0oQrvXhixXlxlqbSTj9+WVLq6qE
X-Gm-Gg: AZFdTZfLAHKL+kNu8bsragJI0LIYqNnfeRCYeotKf+Iz6qmw9GjHtNG1khKNBm1M2ub
	1Jp0mePLLin0bSwJTdUXOCxH3LASWunxuIuaCZsnsZKA4WO1gaZ/asj70vuEhu0fob+hjU6N6oP
	QLxKuy8S/4Mch98FwuqbMwUFaGd817bnd6I/cMgBQEg06sJqFKBf8IWaWylHyjbWPY8DP53U+nS
	qrp6qmonXkiV8xKzNl6l3lLwHlo+43Oma4eKvN7u05ygkYiKkhLpZ5XEuD9zsWKspTBwNMWKmaF
	lj63rJveevYO1Vd8JJwoVthH9Fx0bF5nCTr9bH2Zc/0DByXtc8ax6K6zGofuBdXw5NE9ux9kb2N
	DIacHU1myCIq1iD2uXx6qohO4BBs3QFwy7lFZhDmYo6+UpMpGEz/eLEZOq+cbJ9O19L2lpXE7CB
	cyn1EB6XPD2cCMbwcIWE7MPDas8xl8CH3wdYt8r8IAumw9WrTryP4MRuBd6Cg/sa9oeuXx437g/
	jjujYWCPJIiBHeZJFAOFuO8kOJFCE7oPCviuJo3Uybce8KdqRoVQTmnJh4u6MwSIvwPa+fcR89X
	C/2DSNBjmfvKWSpfjlAdwmlDuAF+25Y4Y+v9ax/lPr7rJ8/CShBOeB/+DZfgcAMBo5P9rmZzLn6
	QigbsdlcHyxjQr3UPKCyYeA==
X-Received: by 2002:a05:6000:1868:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4effbcba6f2mr47869928f8f.16.1798731492596;
        Thu, 31 Dec 2026 07:38:12 -0800 (PST)
Received: from fedora.router.cpe ([178.252.165.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm64134390f8f.26.2026.12.31.07.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:38:12 -0800 (PST)
From: Nima Shirzady <shirzady.1934@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Nima Shirzady <shirzady.1934@gmail.com>
Subject: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
Date: Thu, 31 Dec 2026 19:07:34 +0330
Message-ID: <20261231153734.410780-1-shirzady.1934@gmail.com>
X-Mailer: git-send-email 2.98.0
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

bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
ingress. Such a socket is held without a refcount and is only valid
within the RCU read-side section.

The bridge rx_handler runs after tc ingress, so an skb that carries
such a socket can enter the bridge. For a unicast forward, and for the
last port of a flood, __br_forward() forwards the original skb rather
than a clone; br_forward_finish() -> br_dev_queue_push_xmit() then calls
dev_queue_xmit(), which queues the original skb past the current RCU
section. The skb, and its sock_pfree() destructor, can then run after
the borrowed socket has been freed, i.e. a use-after-free.

setup_pre_routing() already orphans such an skb ("Must drop socket now
because of tproxy"), but only on the CONFIG_BRIDGE_NETFILTER path; the
native forward path does neither. skb_do_redirect() and act_mirred
orphan a prefetched skb for the same reason, see commit 47a06e426ed8
("net/sched: act_mirred: orphan a prefetched socket before redirect").
A clone never carries a socket (skb_clone() clears skb->sk), so only
the forwarded original needs orphaning. Orphaning earlier, before the
rx_handler, would break local delivery, which consumes the assigned
socket synchronously within the RCU section (br_pass_frame_up() ->
netif_receive_skb()); __br_forward() is the single point on the
forwarding arm that every non-cloned skb reaches.

Orphan a prefetched socket before forwarding, as the sibling paths do.

Verified with KASAN (generic): a cls_bpf filter on a bridge port
ingress assigns a listener to injected SYN frames via bpf_sk_assign()
with no action attached, so the frames continue into the bridge, which
floods the unknown-unicast destination to the second port with the
original skb. A plug root qdisc on that port buffers the forwarded skb
indefinitely. Closing the listener, waiting out the RCU grace period
and then releasing the plug frees the skb afterwards; without this
change KASAN reports slab-use-after-free in sock_pfree() from
skb_release_head_state(), with it there is no report.

I investigated this issue with the help of an AI assistant. Prompted to
sweep the forwarding paths that can carry a socket prefetched by
bpf_sk_assign() for ones the act_mirred fix did not cover, it identified
the native bridge forward path and drafted this change; the KASAN
reproducer described above was also written with its help. I reviewed
the analysis and the patch, and verified the fix on a KASAN kernel
myself.

Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
Cc: stable@vger.kernel.org
Signed-off-by: Nima Shirzady <shirzady.1934@gmail.com>
---
 net/bridge/br_forward.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
index 321e634955..e2d70637e3 100644
--- a/net/bridge/br_forward.c
+++ b/net/bridge/br_forward.c
@@ -14,6 +14,7 @@
 #include <linux/skbuff.h>
 #include <linux/if_vlan.h>
 #include <linux/netfilter_bridge.h>
+#include <net/sock.h>
 #include "br_private.h"
 
 struct br_fwd_dst {
@@ -110,6 +111,11 @@ static void __br_forward(const struct br_fwd_dst *fwd,
 			kfree_skb(skb);
 			return;
 		}
+		/* A socket assigned by bpf_sk_assign() at tc ingress may be
+		 * held without a reference, don't let it leave the RCU section.
+		 */
+		if (skb_sk_is_prefetched(skb))
+			skb_orphan(skb);
 		br_hook = NF_BR_FORWARD;
 		skb_forward_csum(skb);
 		net = dev_net(indev);
-- 
2.98.0

