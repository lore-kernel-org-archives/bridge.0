Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559410;
	b=2PihZW1p1NWyuPx4fMMHKGDRunlHsO3TiyUndCGmRQKSotmzERvcCeep6wzweMcgpAM6
	 KL1Qqi+1NgMmRw9tv71t6exOD4P9l8Z3YylyTQ8t2y0k2A3orc18e8vvBSviY69PSInXq
	 TdctO8EzplfsyNJlDQ9chQGOjZXK8w+YHdcr+Zq8ZaKw3zDiUMkRB9SGaz89sLMYGVP5l
	 +QiTMFAYWZ06BqtetMLdDLCJV7DHwHhZ9WPXi1PqqGn9zOReplmQ1HFwcbTBwQIyYiwmH
	 2V39ui6Gpjjbq53DluLrw/2Tm6UyNFwMW7dXOLy4KxgWyMUqtoEXZQrIAKzlGyqX9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
	b=BPF4QvOFAcT7zegPhQhGZ7kI2BuuAPZaoGQ6ilOx/Eq/SrQFcISOsi1mlHLpPSJhh3nL
	 sHyryiqHRRLrsWfbdgHYfQvRUOoTP+S3b785AJNRi8zG5y6LxuwhpZ1HsEsldvh9VNKVe
	 xUm1TAXry3pYAggjISOvnoDvxRpfEU0/ZDsO8KQtKD8hm7bqHJefOP6wOvqWhJPIrwbLS
	 UcAR39153QznRTPZ4NvNeMo7bqJz1SC6nsBiwWGRKqzCnBdgN6jdRdaUa01g9skpYC3PT
	 cz6hwj/Ub1e7jJoa1xxHahSvBlt1Uyq/NEADoV9f4+i2j6oFuA0YHYDKGT4G3lHxAhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=ELUBDC3l;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B19606A68B
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 15:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B19606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=ELUBDC3l
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso2225704f8f.3
        for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 07:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798559408; x=1799164208; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
        b=ELUBDC3lvyYiw9KgOWLXZfA3xjOeqNwjiNW4aKdp2oYcGSZ/Pc0fAWpQXyOnuvpsxj
         SZHI6ndqX2q/KL8obLbfi4gg+sD0BZB9k17nUn30Pc8Kwerq3E9QYgouiXc+06l3aW7m
         WiCnf69oBddg7eOwptQ2gPn+en5UvaxDtS328vdaR3aMT9b3PW3jApbr3aUlOGG3P22M
         OeNh3tk/ZLrGBGdRaIE64kL92AufgdvgcGA2cttxN71ON0+PEdtZwgEumw28xTfeJ6D6
         zcFeohTmpfEepBWj+cC5TyUrXDQrVSllBlmWGbP+0vLOD44ZIJxosBUh/uU5TUTZ+FdD
         L7Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559408; x=1799164208;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
        b=bhJ2aMoAlTVUbLxNnPmelzOQUFfmhGBiUHTC1qBm/gGwU1o4wp3SZLN5s9CnPSc+rX
         NHcXGdF0diH8w80711eaxV1A4gxnA4qXhcEbPXUuKEw4y6mX68b/AmxyJtldlihNa5CZ
         O0Ktxd4npA4esl3QU8u5isLjFk0X3tnWXWMG8TppPMBBhHrvR6AAGKmBLpOHjc7ujPuc
         J9ErLYgX2jaCKNaqDouSrWRcJS6bONwV3hzu6x+e9ffLpf976vE/rRy19s0HByAuqW1k
         ZXKkDf7gYxfTd20Tvt6i8jUcBkoBnXht6Ob8hmTh5ZWqZrK61Ijq5p0y7bgo/QheDO38
         WImQ==
X-Forwarded-Encrypted: i=1; AL+hErEQREYbZtKH5WplSUW97LNsIpKaqbYCxy58Uh2XwrnxAsRk0feJV89qCJXmQoKY1STkMEZSC2A=@lists.linux.dev
X-Gm-Message-State: AB4q+uGJWFglgwASDwSN27TxqbyPbNfqcc6XrnIWpqsptiHs97EV5Yvo
	LdV362g8GfSrgOhV3RiQR3EINpi0/SGK3memtidBhWam+tbbo83abXlOZ4a8O2m4YrA=
X-Gm-Gg: AZFdTZcQo3rM7Zws3HpSvcvXd8cxtMmQbTFbJdEFdyRppdXaaThlxn2KOQjkQDDOL1a
	4eif3sB2rxiU5t3B79s6A+V8kUrwIWra3KswmlwbNPQhz1YKBYgNYFJ+ImQJLVArm7m2os4yqFN
	TwbTSyOVkAJlIHebO3hln3mknRq4Sb478dBS9ZnvwBgmoO1VSPcD92xizgfIvd8AUTkIzwH+byT
	3mQw/EZH+M9SPApNiuWiWqWk0EiztcX+tO957/CziGb823QRJA7N7DQujV/lBNgg96ms6zpZ+ke
	MozcOmZ47sXgxAUun48swZ6pfE1Fjv/KFoIQUYMijDS7YJrT5yuw2kQBfdbPWfJf//4bbVEeDyU
	F6s2qBuS50OpEGInDAz4kb6kIMkBm65BT+02hwJdFrrWwlhHtsG1UZbql2Law3pGRocuhrgsxYg
	jHJO4ukYGpqCf35vPvOcfTB8WBQN/ZTSVVZTSuLdt67X6RJf9I/kCvUXIbKduFE1yLtlauPCt0W
	3ouv8ohZ2lNQVghEx/QtS514gvPiRY/jnePIYOFcoU0JhZcQtiKSe4gM/XEwmafQpJqUbRlVHsX
	KOPZQlI9z443qYug9V+MSLlUiX3yyEpVqVxMoCfKefAbO8T9yMSW9mdG
X-Received: by 2002:adf:e70b:0:b0:4ef:dfb5:d64a with SMTP id ffacd0b85a97d-4f00def0886mr29798371f8f.43.1798559408244;
        Tue, 29 Dec 2026 07:50:08 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm66708490f8f.57.2026.12.29.07.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:50:07 -0800 (PST)
Message-ID: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
Date: Tue, 29 Dec 2026 17:50:06 +0200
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
From: Nikolay Aleksandrov <razor@blackwall.org>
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
 <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Content-Language: en-US
In-Reply-To: <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 17:18, Nikolay Aleksandrov wrote:
> On 12/29/26 16:01, Minjun Choi wrote:
>> act_mirred can redirect packets from a device without link layer header,
>> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
>> MAC header offset is then the start of the payload. The receive handlers
>> of the Ethernet device take the payload for the Ethernet header, and don't
>> check that it is long enough. Two of them write to it:
>>
>>  - The ebtables targets snat, dnat and redirect, if the device is a bridge
>>    port.
>>  - bond_handle_frame(), if the device belongs to a balance-alb bond that is
>>    a bridge port.
>>
>> With a payload of a few bytes that ends at skb->end, a part of the MAC
>> address is written to struct skb_shared_info. It can overwrite nr_frags,
>> and skb_release_data() then releases whatever is in frags[], which is not
>> initialized:
>>
>>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>>   RIP: 0010:skb_release_data+0xc8/0x200
>>    consume_skb
>>    dummy_xmit
>>    dev_hard_start_xmit
>>    __dev_queue_xmit
>>    br_dev_queue_push_xmit
>>    br_forward_finish
>>    __br_forward
>>    br_flood
>>    br_handle_frame_finish
>>    br_handle_frame
>>    __netif_receive_skb_core
>>    netif_receive_skb
>>    tcf_mirred_to_dev
>>   Kernel panic - not syncing: Fatal exception in interrupt
>>
>> An unprivileged user can do this in a user and network namespace.
>>
>> Add an Ethernet header with zero addresses and the protocol of the packet
>> in this case. The bridge then drops the packet, because zero is not a valid
>> source address.
>>
>> Dropping these packets in act_mirred would break setups that work today:
>> if an L3 tunnel is redirected to the ingress of a dummy device, the packets
>> reach the IP stack.
>>
>> The bug was found, and this fix and changelog were written, with the help
>> of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
>> and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
>> crash the kernel anymore. Ping still works between bridge ports with a
>> redirect to one of them, and from an L3 tunnel that is redirected to a
>> dummy device, with and without a macvlan on it.
>>
>> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
>> ---
>> v2:
>>  - Fix this in act_mirred instead of the bridge, so that all receive handlers
>>    are covered (Nikolay Aleksandrov)
> 
> I did NOT propose this! Stop trying to fix something you and your bot clearly don't understand.
> Also this only papers over an instance of the real problem, it can still be triggered.
> Perhaps one way is through rx handler registration and the registrar can request packets
> to always have ethernet header before the handler is called, but that adds a check in the fast-path
> and deals only with rx_handler users, there surely are others.
> Also mirred has egress which needs to be audited, I'm pretty sure the same problems will exist there.

What I was trying to say is that it would be good if more people are included in the discussion, there could
be a better solution that doesn't require the fast-path to pay that check or alternatively we
might end up with the scattered checks in each separate driver if we can't come up with anything better.
So I'd stop generating patches about it until some consensus is reached.

 
