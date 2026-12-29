Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557536;
	b=EIOhvifYrI8RkYIglT7CSa4qZPX1Y0d02UxY9hUBzFDx3vIT/D6MOaX23DrULf4fmTXy
	 WYTsYHs6lfE4aLbCCH3vNDaGUuFutGB/LgAaHXu/MAAHtjnPn18xmw2kwauA1mAA7o5nI
	 aR/6BpxPldgHHRq/WNRZHIDk6b3vEqTVxIgpX8K3eMYIDgAQ0lGRey3xRrLmBzz2pm2Kb
	 bGWxIdX272GPB009kXximUSuTmR+g/C954sZhcvoX1WTPWFkxQlO99BzIA+Aonx9q2E8W
	 P5bZ4R38a4jBodFh3Hy20tgV/rX6Jjb/yM3d0GK4cYQgG59aZio/JQtlJXZF/t5vBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
	b=j55B2x3GaE6nB7mCgJmMV1hnCvgUIEngprXcyd0nBmRQesQabiZxSyIAYDQcKzSOgqwO
	 h4HMbQOh8Yhmf9hFJXP8upZOF1kMfV4EHB6MtsPxNk2Ng7dN7iH4GjIfib7Y2+ohG6ql6
	 F6QMT8OIqRXVpsPoRNRnmL7BhQ9rctuXUdzdaH6Uh59St3EV2YKPXnNN2A/rVA8j6Zn+Q
	 2kxiYAW9FahI1qac/FnDcoiM/7KJIDPboXSFTF1KY9Cjo0jd4CDaUD9+TIvedUCcgDO8Q
	 53+XFlnuLCpX+QTCC5UNCL1BgHFPl1w+/SGsh3dXem+clrO/2Mx9MnJ67llux0xLDDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bUp43zlR;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D7D606A31F
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 15:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bUp43zlR
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1579078b9so2984615f8f.1
        for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 07:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798557534; x=1799162334; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
        b=bUp43zlRzkm8wMpXYzzqelQL9ikBGZK7IkvZ4dg/XGnxFHcrK2hjbvw8J9ai6YByOs
         95qMKtaOImCohPCFOElvstzmWH+SRegkrMSFvFb2EKLWJQhcXNmelun2OMCKcmfXhlaX
         kE2oohnpQZLUpz/tN4wvwm44bmDbzgV8/aVGIBd22c4F3UA3TpoAUYo/LEbnCoIICj/T
         CICNs/ZmArZWYcsl01dkx8iePgVjfzAmTklEshHZ6yt5pri+tolC2yEjkQzjcVrvzcsz
         EFelduRsZFZruat9OnHI3oMu2bBF5TtRmMdG4N4gCFnwxC60LiPhJDauuqlQmAjvz0R+
         TFrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557534; x=1799162334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
        b=vsFMnMiqaIRY+sBl6dyI04hXhOsisN/y/t25Aq2nWOHMAJcPI6cw5aJnHyPFaxI0Rb
         /NIQgy3kRpNRjm6C3mUDcqlIsWn7uv9f+67XNvqKn1Tp9SX2Rd1hR0/8Fregx3rplF4t
         lrsu85caY7EyvbkWKiFrB/Xzga/CAj4bP/w/aImuIVQOJp2OZmRgA//wYxzEMgcw9ssc
         iA+7cNORLpv15FTxo7RS5JiFO3+i14CVWtSZudR7OutCehHUYdYwG3O9yqI5+QAM+oKA
         /kLciTLNk0+SbVoeRYrJMcGYhtKPaugIzLnM86hkk1sbYCg0Xik4JD5OErUxaUVsZvXW
         EESg==
X-Forwarded-Encrypted: i=1; AL+hErEcFv6kAQruCmS4c2glexEkZenmiUEUkw2Q+zH/h+VzZT5708rTb6d9F2uCa7YGhyXZ0Cho+5g=@lists.linux.dev
X-Gm-Message-State: AB4q+uF6d1+yn3JZcLcnOcU3rHw90CLKc2EQPjMRFXqWQeVjUYlifIai
	agJU8WxJRI6PaSnMpt8mLLfgBbnfIJkpBKS08ZeNC2PUFy9XPDp9CGTwn+5+/NLb9hQ=
X-Gm-Gg: AZFdTZdsYoWUEGh52WBAmQgTtlKEVi9eBMZsFkxTDTupSUaXXNVoFUlvcVnj3lysWlV
	6eFuYOrw95V4Z7nN9npfCLJtTxCOM9W4kY8oSdvcj2ri8GrGIgi3tA1X4usHWV0N+NOLHtn/HL/
	Pbto5jG0hcBRtZIOI4Oi/Cg1dQhVj7Edpl9OWyZOwhnl3UvvxTwvjsEGFyBNQHYaZmzWl1ZLNDn
	KitPoGJx+qst0A9/QPPWCApDFxKsCOv4W6rJCLDdCEL8AVUZO6z6ARiYRBgi8BCvOFVRKrCja4c
	DO3CAkWX7tzvGkMzy3B2WCSPoq9nTSuF0kf7wSkZpLxPa7Dn2xPh6cY5ZHmHpKoyaL+D8YyY4r6
	i0GZxvw2gaHhmNonLz7kdNIGp0lQPvtYVJPU3+HTnhiHM5d+t/gZNQiwuJuRK0HzoqurkU4a4Zs
	ExAFKQ0lsSRHatYUryouYo8ODuyTKzYEO5oPt4kgyWXIce8EwdWeVPrxXtdjPWpdsUqt2p7FnZN
	yBhsocDVdJPE8HCAoxwbwcUUh0u2r01NK2TwRTAFLPotVth0vTDSMdjQbWaxu4pNd4DilAegECr
	K1gIqCx1MliV1tEhuT5Mn+1/tlhMgK4KTAGHDTotg+RBMMOMaZAdqnc=
X-Received: by 2002:a05:6000:1862:b0:4f1:53ab:1c66 with SMTP id ffacd0b85a97d-4f1670aeed5mr14139075f8f.1.1798557533822;
        Tue, 29 Dec 2026 07:18:53 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm43286946f8f.52.2026.12.29.07.18.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:18:53 -0800 (PST)
Message-ID: <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Date: Tue, 29 Dec 2026 17:18:51 +0200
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
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for
 Ethernet devices
To: Minjun Choi <sbfmt06@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>, Jay Vosburgh <jv@jvosburgh.net>,
 Hangbin Liu <hangbin.liu@linux.dev>,
 Shmulik Ladkani <shmulik.ladkani@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 bridge@lists.linux.dev, bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261229140106.657-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261229140106.657-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 16:01, Minjun Choi wrote:
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
> MAC header offset is then the start of the payload. The receive handlers
> of the Ethernet device take the payload for the Ethernet header, and don't
> check that it is long enough. Two of them write to it:
> 
>  - The ebtables targets snat, dnat and redirect, if the device is a bridge
>    port.
>  - bond_handle_frame(), if the device belongs to a balance-alb bond that is
>    a bridge port.
> 
> With a payload of a few bytes that ends at skb->end, a part of the MAC
> address is written to struct skb_shared_info. It can overwrite nr_frags,
> and skb_release_data() then releases whatever is in frags[], which is not
> initialized:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:skb_release_data+0xc8/0x200
>    consume_skb
>    dummy_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    br_dev_queue_push_xmit
>    br_forward_finish
>    __br_forward
>    br_flood
>    br_handle_frame_finish
>    br_handle_frame
>    __netif_receive_skb_core
>    netif_receive_skb
>    tcf_mirred_to_dev
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> An unprivileged user can do this in a user and network namespace.
> 
> Add an Ethernet header with zero addresses and the protocol of the packet
> in this case. The bridge then drops the packet, because zero is not a valid
> source address.
> 
> Dropping these packets in act_mirred would break setups that work today:
> if an L3 tunnel is redirected to the ingress of a dummy device, the packets
> reach the IP stack.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
> and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
> crash the kernel anymore. Ping still works between bridge ports with a
> redirect to one of them, and from an L3 tunnel that is redirected to a
> dummy device, with and without a macvlan on it.
> 
> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v2:
>  - Fix this in act_mirred instead of the bridge, so that all receive handlers
>    are covered (Nikolay Aleksandrov)

I did NOT propose this! Stop trying to fix something you and your bot clearly don't understand.
Also this only papers over an instance of the real problem, it can still be triggered.
Perhaps one way is through rx handler registration and the registrar can request packets
to always have ethernet header before the handler is called, but that adds a check in the fast-path
and deals only with rx_handler users, there surely are others.
Also mirred has egress which needs to be audited, I'm pretty sure the same problems will exist there.



