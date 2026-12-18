Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607713;
	b=jneMkhP9+qCa8OcDYhz1njzLxu9Yhcb9Q9sqPcE1cu6JBx6qEJxHm9YD3zKBXFy4l/NT
	 o5BgmJh/EpuOF6z7dsSWQ82DsNxOgkBxLAA4epsy1gfOLYV7F1OJaKwyZ8ZMn1BNRc44Z
	 X7F+Z6byxUnEqqmpB0JaxRJNm+ZScMOlZkLu05UL27p1Od2+RG0qYcA8sYBuXRjY0vLyv
	 J5GrtPJZzuO6pa0GCT0EesK6iLaahM+qGxUzIJarjV74Kk55hxLgTdozLO+MmFA+VxSij
	 1dJzKuIam/9tkoYi0EeaxWG2SSaT3jeS1ZF6ub77er3veeTo3mtacT5IE0sChwxuuhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
	b=hyz5MNSAew0FcLxya1h9KhSpMZyJ9jT9yEG89rF0xKK08oykbAF14e6vkytnBPdqYoev
	 uKhLqOh4cDmMcRuYdo/Py7I4ZBaD69nMjsEdSZAoyLC+CvN3GrkItrFCGCsSwwEn/+euo
	 INVQUBzuhaV1X740kG991M8/0bDMQZdmtT22oY+3l/gwb8jyaxumV7In9jlhvIuO8ch9d
	 +DCJRiZYC/THXSKTECc4ewzNV9JfowSyOPJDUpUeOKH0xjzEOiZCZaExPUzOJaLw+HK9R
	 fTiUnvRQvReZXqGfZLm1yILgRXnjTAcOxZzV9+J471vOb5ScgAKdPoxg0w/Km+WIZEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uarZpzQI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586B1606A693
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 15:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586B1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uarZpzQI
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9244388f85cso20821486d6.3
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 07:28:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607712; cv=none;
        d=google.com; s=arc-20260327;
        b=Mh+L2bZEEvHGIkEpHL0ZfueX2tuuue3GSVb7iNKAlOGhXuhjQLEg57rNngO1udcGmb
         9g8WbD4//3DPM/oHW5JNHjnHdAh1Jrm+YcMSL+iUIJwQgL54AJ2NLO/c+j/SIwce7LJo
         WUm8mqpDbxJBSDELzHfcl70Lu45qTXSXs/JIAv7Pco1HHpDWk2MF4KITRxN9B5S414+1
         3c2KvAxAAy4TTGH4xCJy990zhb/sqyeaIGcxy5epcvZFleZWIKcFSWW6A78EgtrmF1Sl
         I+Vw80zrTsutWaHRmmPiqRjRXI142VcCeu7Y1AfE/souTbQ8JG0LdMvxmgxEZBfRskh/
         L0Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        fh=jh+kRGn8iaH3fP/YsCLXYaS46F5tmeuQjzJLZ0X3Qsw=;
        b=ACImkDVzAKqiLo60g2QL2113VvQT5QE0CdsWFqMsHL64hEVQdL6M0+EwM3ExF2zrAK
         VB11+fCRUXzVGmNWotKnmykfdxW3icQ/9YoqHniX2IVA7mAHyssr1CTH8fsDX3cS774E
         c9TjyHxdkQ2itNEBS7/d0TGszBBtcJSio9vIxLFCq9DGkZil5gh7+8o+HJH4RGN9bs2V
         yT1d0JOgcYCPDkKBTaGoB1fhi7Y/GbULxTYErSXElo2gYmfIpC682NLMVtdNkGJOSbdA
         8XfUMhcz68b4nHrw7mNvYfQifKpzoKhWJ+69gZ7+O7YZydqrxZk/EXxjIdNRqUsDzwl2
         VtYg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607712; x=1798212512; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=uarZpzQIs+DIw3F+plJA7JEnOJMeZAlChKUPWCzpho9GVBp/2sdG25xCXe/Ja0U15r
         ROGSqXnWhSjPYIkhJOoXZM4YXah2SB1RNO7CfX3YP7ux6NLOABBwUpvDQfqmmcG0q7p6
         B7TqPcDXf4SKAyLUn2thdelWnX5A7bfjQ2ALzop+d7SYzASUL4UHa6YXe2EXvYBnhQjD
         4MeXo/UCtj8bOcp/j9MyFSRvftf+e7X+VGSXnoQuIMwJwSSMGrbFy4xAtRnVDde1wGZS
         tblK9TgRTGjsfQgLV7yYRGtygr6nZf5mHWDQabLrGmbi1yYLxCxKvGqSdNSOlRN2l9A9
         TkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607712; x=1798212512;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=pK/J/+VUrQfx59X6LIpHfuEEHcq9al0XdveO8oB5zC1ibNUJU9HU5cbozrXO0HxZfL
         tsaHt5T04r9eGK/3Y0ECYtS0Ris4Fr/gfO5WR2AHTOpoOSctmZKpoNDOSi78lMK8HanO
         xoVub8cFj+BS3lUJ/XUhHWj9r6IQbhiUDIfMDdmyLOEtYrPdfa94YZWaXssvh+t9dLB7
         A8IJns55VxvYNJSVL/yW/i8zG/1TdN+WtdhsO+OfOyXY6A06zC8LHFXE5syZ7JT2bi8p
         vsE8oVGuYgqylUZQDp0appQWN+aboCmgOAV6cto/wgtW03J3Gotwiw5niaH3k4LvD6L/
         zvcw==
X-Forwarded-Encrypted: i=1; AL+hErF9xRVY1GkqFtrHrRiJi6SuQIK5+T7pdAFrrh6nz0il5l41Q3FM1+b73uSJqQ5oexyeKNlS08c=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIJha1+COTw0uviAGw2BZ7JzaeW9FEg+BGsG4qmNdOs6zeq/Q4
	dxPsZMqJZ++8fxwNH1HOnRndG7S/0sGQJrnkVVFxw9KQyHdG3GB8uwgSa+VEo8mA3QbIyKLc6IA
	9a02SbpA6o9OqTwyCxXNSbc55aE6qMI4=
X-Gm-Gg: AZFdTZfMW8/byYbOdx6RR7GJR/U1hpyRKF7QYKQgFKz9iEIeoBaGm7vx4GOiZ36FGm0
	bSNM+IQ5iGx2dp10xEhgXgUPDDWQvSdpHl36f+LDOqBWC3hZ2nJuLOqhP2pl/D92NBF8NNSKDNc
	rYgY+evlPtjyZH3tSkNfJ+yCtTSVEEc0VJAPpuXYr6tKGphN4PwAuaVtiKXiV+9enaSsLZmtfKl
	wdi8B2LI2Fir+NtbURllnc8GNBiB7ZLtuRsLtVR88XNuxrrosHO2FAIJ6f+Y2MV39a1XHuRCtlu
	OesZJCgI9l0U2AOAHkAdQuaWBuqvkR9ReFbruAtBf5hLJhqlz0ZCJO7ZvNP6/QEYCYjMY8iOwZ2
	HpV4yvQIIr2Zw29CZtHNaVJLkx46C1BD5Rh6IeXFDi0na7tWnn7tVsoDLZgA=
X-Received: by 2002:a05:6214:29ed:b0:924:331c:71c2 with SMTP id
 6a1803df08f44-92453386c04mr103296256d6.34.1797607712222; Fri, 18 Dec 2026
 07:28:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:27:55 -0800
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:27:31 -0800
In-Reply-To: <179756854321.3144.7071581838975162212@kernel.org>
References: <20261216151816.29692-2-samsun1006219@gmail.com> <179756854321.3144.7071581838975162212@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q5oLTiihjl0xeN7PH34dF0GEkTx8CLfBM99wSmsZLZitcDlC8dOqmubXU
Message-ID: <CAEkJfYNdquAa3du7TOTygwsFCOdXDAzpAeKBfthKt6ew-4ZXZg@mail.gmail.com>
Subject: Re: [RFC net 1/4] net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the @changelink kernel-doc say that skb may be NULL when the
> callback is called from ->newlink()?

Yes. rtnl_changelink() passes the request skb, but a driver calling
its ->changelink() implementation from ->newlink() may pass NULL
when there's no netlink request. I'll document that in the
@changelink entry and clarify that the skb is borrowed.

Thanks,
Yue
