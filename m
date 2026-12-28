Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458773;
	b=IM+Lky+uHs5WLpeUE9YK/UaLJ7YRtiCkPwWEydp8/kABdf178xnKLNwrcTsZOdB+12Xt
	 PFvbyeVaRyPNrljILU0x+QPEttMssmDKhyusMcukJzGaG3j2R8u3f4JODcmiuFHDP2eFM
	 0yICP8dxMHRJrWdZpoo7Sca7h4doyQ83xF/DVo/aiT2IOUF34KL8StxY1za5Oy3BqD2zR
	 pfJWBB1OVx7PufEvccs6Ywm81CRMAk0UENNElzmvnHOE5N9k8zNrJ30/AE5kAMcZUgt5L
	 3is04JKk8bIw1gSLNnEE2SRVQCHEn5nOGtomUYw4RkxljA4wEaAWBt6tgDVJzZQsXIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
	b=0sGJNPlY/6mwoZhutuYG+Uct8tni32rUiJ+jFoST9c4c8kWU2mU8OANE0fTo6feMzGIQ
	 okvU10yMt+sckq2VpPOejr4fW5acoJ5LEtYvF+QEO2P475YyIJZ6Evyia4fCPh1E5LoRO
	 luutO3kHVbZ7g5smYHQpAsL8+hazmgaxAK6dpQa2lnhbKmHSfxNW+oZe9oBTgQlR9GINU
	 w/t4wRI6iunNW1ajeN7hHIaOCY1UxJwf0v1NNd0y6UShsjKHp6+UM8PeGy0oGFlUPo1Uj
	 umX7PW2sl6NZYaiArMYbnEDqugPKIzIFoU2i1EBnoTnyzEuC+ncZcJFCNRTW7yTCw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQtLsBcJ;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C969E606A31F
	for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 11:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C969E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQtLsBcJ
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso3311058a91.2
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 03:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458772; x=1799063572; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
        b=YQtLsBcJgyTzC2vEeMRXCAuUdD6wi+mzZy3xOea7oSLioeD5F4jhOy04TJ06aHbmOV
         c2xi6qqIBGObdVq5eBGYeaOUsZiLAkK46ISHnhthjqD/fIV/Fsp93USA/QG0ImiRw9ay
         EeHKzF6a4p3V37MICYBf7sDYW/cFdTNwDy/PGSyNwP7iUuEzhItJXi8UQlaJzqq0iYbR
         bMaWs3nqB4Y8o4WS2ZI+LLtGEtJbjHd53QEtfeCVBkhCNR+lWjCpLqj3Uvw30P6TT0UV
         Qm5c56bhFWIQVLAkgZmNAEjo/4s7d/7U2l1hi+3gODLB7Lc5QevyqgnOnUbtooDS3AuR
         WTLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458772; x=1799063572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
        b=vgnqCtyX/0sYeYk+KVNSWp5ZJRyFU8rDVw/aTG2q7P++psZlEKcEsK7qFrEM8NjCfJ
         MGZvmt6cH1U/L+OA1oei5pfAidCapCtj7RtlslQdio4jZzp/2C2pJfnZT63JXgnIvHYY
         kOMQSvyCyzxYo+0W+Grwbv7Ou+l96MfoJD7AIlKhLXrv2YQGTw7QDMzThrn8bWOXHb14
         LItT5B9IaQsbyDxKM5rw5TrOf5I03+TEA4zU2yYeMlXviYCxEmkXVUWuHxePVhQec56b
         gWYnfTEEbf+7o0QMUpgkiUJ6SqdfYGnq4itnAx7K6sM8FY99qlV+fdFjyx0fbko491xk
         hXCQ==
X-Forwarded-Encrypted: i=1; AL+hErHPhhNtNSjxqTRhPaeSaCr69OTsa85I4IWt8WPvbotrL7J7GQtMjOuV/+qwkjHvWe5N8uUzvLU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGpTC84deR7dnQ1MAoZUp61+yNaFNEQdIjjQItO7J9nPwrbspAK
	hRm8sWgExc9UXo8cToHnGkBH/sP9r8ZIZDkKWnUESZ3aB/a5PTIr7Ti2
X-Gm-Gg: AZFdTZc7MU4+jQgBHuz58sHSbwsxnc3uPz7/TgMxD2kO0yL7ptQJPgeTahzqqvJ38fW
	DOAygkxO3lPhNvqfHosZHHJ/YPGMB3ZmTCeXpPtMBP8DUpF9oIYumXePHlqvRD679XDW7iupor2
	2dzOnKeNQ51CncXbHaj1nlwlPtWRH/ECwOJyU6t68Mx+3nlIehN4gxFbP2gRG8JaM1JM0yIRE44
	s4nbovX088IPokzwRgPVAxNM6tOOIQmZmM5amh1TZJXKKH1qp41XkwEYbaastuI1G5z2x04kS52
	SIp5ntcdIGcNUEpyD+DojmkBMODZPO+dHtecvBXgQcUZl2Ej34kMRigPWsyrgm6oWpFn0aiDNM/
	tPECljbarWu1hpmfeSXpJQbNlk7Nxlwj1VIT48sQfF8CP7IuM1OCJYlo2jpmrMWhcF8kmGGwsyV
	OiztAXPAIkvc9z3gsNdbBSItoOppvrRTYwjZsuIBpUM/kLuP/qcNJ6ZtrW8uCrPoVNmfv2HwzFs
	V32ay5paKegcRtBwb0mH7J4+Y/oC5GqmNfFBkj1iVYxYl0IT6SkZ7qcJRjhQUP6ZdNXplMFoBmx
	P7x2NyLeuh1zVGM+1VIjdRCHzZQVFfSPodNXTh9ad42L5CGQ5t/QsjRdi+XZps9ToUe9SL1dXSz
	WaiMTOrAf/ws=
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr11593281a91.59.1798458772078;
        Mon, 28 Dec 2026 03:52:52 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm19938280a91.15.2026.12.28.03.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:52:51 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: bridge: drop packets without an Ethernet header
Date: Mon, 28 Dec 2026 20:52:19 +0900
Message-ID: <20261228115219.875-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

act_mirred can redirect packets from a device without link layer header,
for example an ip6gre tunnel, to the ingress of an Ethernet device. The
MAC header offset is then the start of the payload. If the Ethernet device
is a bridge port, the bridge takes the payload for the Ethernet header,
and doesn't check that it is long enough.

The ebtables targets snat, dnat and redirect write to that header. With a
payload of 8 bytes that ends at skb->end, ebt_snat_tg() writes the last
four bytes of the new address to struct skb_shared_info. One of them is
nr_frags, and skb_release_data() then releases whatever is in frags[],
which is not initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   br_dev_queue_push_xmit
   br_forward_finish
   __br_forward
   br_flood
   br_handle_frame_finish
   br_handle_frame
   __netif_receive_skb_core
   netif_receive_skb
   tcf_mirred_to_dev
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace.

Drop packets with less than ETH_HLEN bytes between the MAC header and
skb->data. There can be more, a VLAN device with reorder_hdr off leaves
the tag there. bpf_redirect() and generic XDP also check for the header.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducer does not crash the kernel anymore, and ping still works between
bridge ports, with snat and dnat rules, and with a VLAN device as port
that has reorder_hdr off.

Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

act_mirred itself can't refuse these packets: redirecting packets without a
link layer header to an Ethernet device is a normal setup, for example from
ppp to ifb.

 net/bridge/br_input.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index 74f8436dd90..4ec5b150ad0 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
 	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
 		return RX_HANDLER_PASS;
 
+	/* act_mirred can redirect packets here from devices without an
+	 * Ethernet header.
+	 */
+	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
+		goto drop;
+
 	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
 		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
 		goto drop;
-- 
2.43.0

