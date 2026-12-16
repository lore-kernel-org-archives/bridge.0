Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434339;
	b=PT4scKIQUa3XHJbXttKn0/iRkVam+gHskus5KkFOpepGJ138K2fYhReOIzbTnEWs7yr3
	 3wVNOBxX2/3YwIrwr4cdA7NBpOgahz9XfTxVjcFa8Gc9whe0zQbN/SecQ6RE4CVxdn78Y
	 yf7j0hN8kxaDwfi5ucgk2OVozv7qKTd71hSDCCS2+3glFyvP49bifxWbXKUumwCOwPTy8
	 SWGxK68aNM+n2fBnAtufl582LxTVrxBmL4Qwjjc/3b1KK0a9roV7r6kfejFpt8BXfhvmG
	 8ra9AG8C6UJ8KKX2LsiQqKDI7j7OrMMSvaFiONHZTXidZmqt5tGs8mKgEB5mhs4xL7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
	b=F/Jc46Wilun2PlfpBVQjzb6SNHVlM1fmGPXbv9o1saYqRScCg4YkGZp2nYjMXrK+yaVi
	 N4x/da93pexOUP4yQ+kp5ZhVaB47zfGHByxCvYuXAN4xCM3LDqpU5bdGPqeqbleXr/7G8
	 yWkbAd3u6UlmgFJ+a6q4bO10ko6uVGVA6eDMQhx9J1sFdfWbMUhtBmNyxNv9gjT8GTH+T
	 3ZN7j+Nh5G/aDERQiT+ScTQjU4EH6eHojS+B5w9pdM0m5N97f9i6HigaGhjmZ3z96tzYr
	 JUo29AayWa7Ywd+ZNcaYFCoFrkniP1A4hOt3GO2u/tsr/LbZsrURnuSc65LLii63UxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIZhK2hD;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25EF606A321
	for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 15:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25EF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIZhK2hD
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1525052a1so831903a12.2
        for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 07:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434338; x=1798039138; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
        b=zIZhK2hDHXYLcc4LPjuNCaxPQIQjf9RLqyhU6FB/qT9nrvCyNPs9Y1fKw55qtvm5AT
         MAfqiVVl8Eb6lutMd/mdBJ0uI6l1XlxYhMD68+JRP+fBBMITguahYWmzSV9xbZ6HgRY1
         DU2p4em9KRys4tLpR32oqDTNEh1MynWMZqHr+5Ah8y+EB1yWQjN7R+Zp2IF3ZOdepc2s
         9FvEPya3frrsmbnHgLHq0aluMTJc11Q3HKd0sIPwJ71bKj54gOJMh3qLS0OMcni6Fa/3
         cU2R9y/+wY+tce18ugN+93ihN5UR09P2vuH+jJrJlinV9JMdhg1KrKP6eZx7sgu/H/CY
         pU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434338; x=1798039138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
        b=acBvmd0OIP/WARXGV0p9Fr4Fq+iOwmOlj3ZZQF9qj8lcwA2otcKiSQ4XkJGcr8m+j5
         N9Q4K+Qyf9cRU9mVBGIMED7GL+PamDfUgA4MT7glPvdwVYYY+hFBoKeu+nHghykwD2Jw
         /PA4/hkXTo17myoe9OPdSRiHG6JzFJ+JkC5fTcy3rG7A8irTzJdT1Di2k0WGsm4LTP1g
         AY/LhrKTg70E2BjfLcSwAg7xDHlmtSVeOyrBZROm8o+uUtcsytkrocg4dhuNknnRHJ31
         MdffjfhSw9z6S9MqZyhO6/bQY5j835OZaIDZG4Utij/ajw9ihmiGIRMizeyRuIIkPUgx
         UqfA==
X-Forwarded-Encrypted: i=1; AL+hErE7f4Cy8Cn0SL51wrgcYDlnPvv7jvvDYCQ6w1Qb1a8JW0udoZAvhXx26TVdBdItOg8h8lYqrTI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGwo1sG6BeEk9chLCRZEXNiLIusSr/Y3i8V9Lg2yYBym78rebPT
	3lwJmMqQRlty1xf/58cJk/yzFw8rDMFj8TBEoirhR4I66/JyLKhBydk4
X-Gm-Gg: AZFdTZd5p8WYyFQQFthL1pT1Xf4S2f/SFOxe8KMgd+mwMMnHPWUlXNyXlQ6S3UXxj5A
	IEh4UieN6Li7Ar5Ozo/HPF9u8jKNKpjBuo/7MbeddDphtfIFYZRdGAFuPqongK/djzXuOV7Iv5T
	zUOUP+WnNiKA1n5kJgKkItVJixQVqP74smsbxUHwpvljjiEjYsQwvWBG5RPlvuTTsS2vO03dlMH
	jx8Yd1jxV5N7JnfVLfPtQKmNt5g6OSK81vYhfOUUTm8hCYnNRAbFQt0gW4NxEbVUQSGmwxnRjMR
	9S/VfHKAnExntCl5iniiKkTiGyvVpcEzS0W29CTac1IkDgrLInf272bshrW43NRskzY9IgSiyuk
	nNNRBm0jVO+LHrbid7T2LSwdIuBhVHwVEhbGx+j0vmSWSjYzAAB3uNr1MVNQeTdEfZ3UtABIvCG
	h0LY9DZ1HvV9Njg2YGkILOfPM5CbLINJwvRmjqWMlI/Wf5TvjXDWMTkZsYLuff9BsndVDpfhh51
	HOfEtwaKFuAbopQNwUil7Bf+LR2RPCUkLVsUefQRtxp+sdDiNq27Z7xf245ZA4+Fdbtrb4OtXnU
	dQzOxaXS1KfsdvpZQL26UhoRDZ6tDGWcB15WavGDccoinDidSoMmChpmnPj1Obt5Z/supSdElvi
	I6XeMR4JJ0l1WCbTJ3/3t4GIMZA==
X-Received: by 2002:a05:6a21:3282:b0:426:a12c:c3b9 with SMTP id adf61e73a8af0-4282da30cc9mr2653868637.9.1797434338187;
        Wed, 16 Dec 2026 07:18:58 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:57 -0800 (PST)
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
Subject: [RFC net 4/4] net: macvlan: Check netlink credentials for bc_queue_len
Date: Wed, 16 Dec 2026 23:18:16 +0800
Message-ID: <20261216151816.29692-5-samsun1006219@gmail.com>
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

macvlan_validate() rejects an IFLA_MACVLAN_BC_QUEUE_LEN above the
default unless capable(CAP_NET_ADMIN) in the initial user namespace.
The validate callback has no request skb parameter, and
capable() only tests the sender and does not check the socket
creator's credentials.

Move the check into the newlink and changelink paths, where the request
skb is available. Use netlink_capable() to check the socket creator
for implicit-destination messages. In-kernel creation without an
skb keeps the capable() fallback.

The rtnetlink entry points have the request skb, although validate()
does not receive it. Invalid attributes are rejected by validate()
before the new permission check, so a malformed request can now
return -EINVAL instead of -EPERM. This patch depends on the
preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 1a930d5734b7 ("macvlan: require init-userns CAP_NET_ADMIN to raise bc_queue_len")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/macvlan.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index b0509b352d32..76165c8be4b7 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -1353,15 +1353,6 @@ static int macvlan_validate(struct nlattr *tb[], struct nlattr *data[],
 	if (!data)
 		return 0;
 
-	if (data[IFLA_MACVLAN_BC_QUEUE_LEN] &&
-	    nla_get_u32(data[IFLA_MACVLAN_BC_QUEUE_LEN]) >
-			MACVLAN_DEFAULT_BC_QUEUE_LEN &&
-	    !capable(CAP_NET_ADMIN)) {
-		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_MACVLAN_BC_QUEUE_LEN],
-				    "bc_queue_len above the default requires CAP_NET_ADMIN in the initial user namespace");
-		return -EPERM;
-	}
-
 	if (data[IFLA_MACVLAN_FLAGS] &&
 	    nla_get_u16(data[IFLA_MACVLAN_FLAGS]) & ~(MACVLAN_FLAG_NOPROMISC |
 						      MACVLAN_FLAG_NODST))
@@ -1482,6 +1473,23 @@ static int macvlan_changelink_sources(struct macvlan_dev *vlan, u32 mode,
 	return 0;
 }
 
+static int macvlan_check_bc_queue_len(const struct sk_buff *skb,
+				      struct nlattr *data[],
+				      struct netlink_ext_ack *extack)
+{
+	struct nlattr *attr = data ? data[IFLA_MACVLAN_BC_QUEUE_LEN] : NULL;
+
+	if (!attr || nla_get_u32(attr) <= MACVLAN_DEFAULT_BC_QUEUE_LEN)
+		return 0;
+
+	if (skb ? netlink_capable(skb, CAP_NET_ADMIN) : capable(CAP_NET_ADMIN))
+		return 0;
+
+	NL_SET_ERR_MSG_ATTR(extack, attr,
+			    "bc_queue_len above the default requires CAP_NET_ADMIN in the initial user namespace");
+	return -EPERM;
+}
+
 int macvlan_common_newlink(struct net_device *dev,
 			   struct rtnl_newlink_params *params,
 			   struct netlink_ext_ack *extack)
@@ -1496,6 +1504,10 @@ int macvlan_common_newlink(struct net_device *dev,
 	int macmode;
 	int err;
 
+	err = macvlan_check_bc_queue_len(params->skb, data, extack);
+	if (err)
+		return err;
+
 	if (!tb[IFLA_LINK])
 		return -EINVAL;
 
@@ -1653,6 +1665,10 @@ static int macvlan_changelink(const struct sk_buff *skb,
 	enum macvlan_macaddr_mode macmode;
 	int ret;
 
+	ret = macvlan_check_bc_queue_len(skb, data, extack);
+	if (ret)
+		return ret;
+
 	if (data &&
 	    (data[IFLA_MACVLAN_BC_QUEUE_LEN] || data[IFLA_MACVLAN_BC_CUTOFF]) &&
 	    !rtnl_dev_link_net_capable(skb, dev, dev_net(vlan->lowerdev))) {
