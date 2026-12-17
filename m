Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489741;
	b=huQ3pQBB3iqcVXoMBtsaYi5TwTrH3419e70mfkjrhxzHMY/HtOP7ZO0gYC/EmH3LVi8Z
	 qokPq8e70GL0luhMATzUJ9YsreL20v04YqpYd2RQj6YFbPYwW9PvVr89yyR4hffi0DzBi
	 V04h9JacYF0REXwNB+t6VetZrje8HIr8Kb7759efEoQDwPXKZQ7aceg46GomgxbrK61cb
	 gTp+dhdaSGjJtihU9N5cHe2t9CWMjm0KM/vhK782ZDqtPUc/7A7cHk9DBn7rlROE18sB7
	 XRTCvISI0h16PkCkPdAhFEy0g+avNOnzoVW3rbbEIH9oPOmgrwlXFU2iL3e5bU8hnDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VYJ+BMnrgGoW8KfYN06ZLp1v8ueHEhpE1Syh5bhtDVw=;
	b=QnnuJCTCREzG5/aZyD48o3Ev2+mNeZlvuIvtxe+ROqgW/ptwVOJceeoHzz0PtmmbTS+j
	 PLBxsSDt2ZTBkw3wz5QS5hqgwsarT3zDnqPQYp7emqHGMkewNeAbPac7LCFaE37wmiKwL
	 lSQuHG2vBi8Bqsh/FveMtGKEJAy7inAwbpO3SrQTbRQlbHo+3hU7h3D1UYwdTjIt9Zjdv
	 aU4sbzrfsdiGcEpG+ZZNlGxFJqeCV0CkMdpjf/EaM1jIH/H2qyEHVz+R3Uqt9jqJ5J0Bs
	 BFH3Bw12b0mSKIlMzqNp8BGvP4l1AlFx1UDkHv46MiTK+llevXAFn/CPsIW37NGYWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=YHIu7rCh;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B370E606A320
	for <bridge@lists.linux.dev>; Thu, 17 Dec 2026 06:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B370E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=YHIu7rCh
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso3644405e9.0
        for <bridge@lists.linux.dev>; Wed, 16 Dec 2026 22:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797489739; x=1798094539; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYJ+BMnrgGoW8KfYN06ZLp1v8ueHEhpE1Syh5bhtDVw=;
        b=YHIu7rChsPkN/4+nhUIyLBUB12oE/egk9JCW6vShVGoNjnB2iROt50JV9rTCOr0R8z
         qsfS3hz/J2NTYiHcpKe7Zz+Dex9OB4pO+te2QXJJVJQjvA3xHGiilCDTKxYFHXvoItoA
         l1LxM/WSk1IntWOmnk4bM8oDc7p7gxfT58oYiQomjXNsnhigK0NMmxbkmw4t2uDSElZJ
         tJZx0ynohI4zJiX10P/yJ8BqwuNhzIeIwanTDXU0kTFg3iLPzUyLvpkP9ztVtQB0mzUw
         s0/BcM2QoBghtrIBhVa1CYxZRgggaZ5qDI2SyoIUoLY72LXEhtnkCt6D6nw36FdX6guy
         1/3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489739; x=1798094539;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYJ+BMnrgGoW8KfYN06ZLp1v8ueHEhpE1Syh5bhtDVw=;
        b=ZGDWQpoATTdXQ4lEO1I6rqnwGQxcsKYOg5fFy7jeRJXK252k8kFzpxT04DmvqiSmz8
         zRNGwJqRhzKnDi1uN5aJSH8eFDeh3qmo4EAZJw8D/CyZM0F9lfV/nsmOyF7aoQ5DD7dK
         aTkb/g+/oQptIvfW2BtFQ908XLNKSRqlzEbIC24NcEyj0zcs2eipE/rwucHHY1oLCOji
         RzcjkboXxMRYLvB0v8LD+kbEdTYQ+bBZ8hvYIVorN1ItiWvKI+cNA+LF/N7ZKqJnuIj2
         YYsWxq2t0fLAphJwfIGowUem86AYgi2z3PJpmwIUnmdVRT9BFlz7cKM4iRKeD14H0Z8L
         jp0w==
X-Gm-Message-State: AB4q+uF7fj4hN2lkP4qYD13j41EbYn0IWPWdkQYIE1xfuRuE1CEDCRB/
	Kn833WBPnykA6In7/3/w6MYgZ8xytiqVNYfiNAnKckEd70IVvksYAj9AmpLzzKcXFNA=
X-Gm-Gg: AZFdTZfQ9OZY4C8CJ2c/A8lli/9ufa/qhCpjR818oQgGGak10+yLBimCP8HbfRV9o5U
	MAFx+sQwxQ6RQdXwf/GVgLbvHLRz7V3LpeotLVCwnnQ7ES8KO4qy+B7nU/QodI1pLn8vExJefi3
	bUdpQPmxgvegFfgM95/jONwtZd1fjLZbU0f0AH92nSb0th0/qZPk9CKirGtIVcRxO+XiczjJHKo
	qoi/cblZUPS3g7nBAKh2IEjzlyFJkbudm/9ULRFn31JG2Dwvb5u3HoFj3Bq56+2lHlF6DlvDII9
	HBvRWOwMV6VUMmJ6JdPT0hsMPGcxKZx+rrwvMGj4KAigELSgP1vFiABOUUpbJj2IaWCSsf8WttN
	OxrziMyvfJVvfWiUk8QbARozv9LWxs4+gp+hhey76iWjcLUT61phTDDpattgqsKhrDMSgGjApHu
	AO2qIPo0sHvCJ35KsX6nGZgQ5aB3p8jvBufAVIRVV7zj1QI/hWOYQMbiYyoOLmAzCRMy27BayLK
	CgygY7Ed316EWYaRZwrFsHaPGmVIJzXs4nG80p9bxt7hPtufXKjkXxwYaLaAiJkhmr/9Hp2g+eC
	nixwbCBdKDBdG3DtmdLNzpMKd38t7G4sxzI813SmvABCEWHCrFwOaFp8zQkLQEsEnwo91gJRaTm
	n98nf
X-Received: by 2002:a05:600c:3b8b:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bda0a34f72mr5993075e9.29.1797489739108;
        Wed, 16 Dec 2026 22:42:19 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd934852a2sm53711445e9.2.2026.12.16.22.42.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:42:18 -0800 (PST)
Message-ID: <24ac407f-ebbf-4453-9531-ac53a8cd94b6@blackwall.org>
Date: Thu, 17 Dec 2026 08:42:17 +0200
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net] bridge: match the leaving host when shortening
 the group timer
Content-Language: en-US, bg
To: a2071264258@gmail.com, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org
References: <20261217-bridge-m2u-leave-v1-1-458a646acccb@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261217-bridge-m2u-leave-v1-1-458a646acccb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 04:04, huanglicheng via B4 Relay wrote:
> From: huanglicheng <a2071264258@gmail.com>
> 
> With multicast-to-unicast enabled, a bridge can maintain multiple port
> groups for the same multicast group and port, distinguished by source
> MAC address.
> 
> The final loop in br_multicast_leave_group() only compares the port before
> shortening a port group's timer. Unlike the preceding loop, it does not
> use br_port_group_equal(). A Leave from one host can therefore shorten
> an unrelated host's timer to the last-member interval. Without another
> report, that unrelated host loses its membership prematurely.
> 
> Use br_port_group_equal() in the final loop as well. This matches the
> leaving host when multicast-to-unicast is enabled and preserves the
> port-only match when it is disabled.
> 
[snip]

The change makes sense and it seems this case has been broken since mcast-to-unicast
day 1, so I'd suggest targeting net-next.

> ---
>   net/bridge/br_multicast.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/bridge/br_multicast.c b/net/bridge/br_multicast.c
> index ae4fa050b..3ea377643 100644
> --- a/net/bridge/br_multicast.c
> +++ b/net/bridge/br_multicast.c
> @@ -3833,7 +3833,7 @@ br_multicast_leave_group(struct net_bridge_mcast *brmctx,
>   	for (p = mlock_dereference(mp->ports, brmctx->br);
>   	     p != NULL;
>   	     p = mlock_dereference(p->next, brmctx->br)) {
> -		if (p->key.port != pmctx->port)
> +		if (!br_port_group_equal(p, pmctx->port, src))
>   			continue;
>   
>   		if (!hlist_unhashed(&p->mglist) &&
> 
> ---
> base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc
> change-id: 20261217-bridge-m2u-leave-bbcab0c8e475
> 
> Best regards,
> --
> huanglicheng <a2071264258@gmail.com>
> 
> 

