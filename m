Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828145;
	b=lSLgP3m7iNTbaWnfakDBqx5RTK/Nfx4U04vdGSo8CvlrSRsznknAYM3+yttxRNoVNWts
	 gSwXjXQQrEIwbLMK1TP1TgbXGFHLHqtb8DLs26th+bwfW0kEZ3kGhnhtyuC+tixv0qUYe
	 cuLjuH/vgW1H0McLv4lsyvbvzr5PC8wLKM5yhMq2iggdBQJMMCx1lQsDHor4e5qSNc+UM
	 M4RjlUYLg+jdnRrmsGOamnCg1eN+pe7Y6a7DtXl0/1V7QKf3viNxWr2heABnBncNhrBwQ
	 sTPwVx3/qxzPgJZPFuR2AcqefY6WIUMh3TAiz9Qs5oR1CMAE082mU24nnLwWcdv5ZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828145;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=r3od83KtckBRnEw8YWrDXi86naB34bJKKb1HJQ6ix8M=;
	b=VxHM03jRv6fHINzPD1TileCVRadhlbgz+1ICNX5Bba1TvKOhIKrHOKQlXhtNt/aS0Fn5
	 z3ZtFbFbhVcVavv50ZtbcUnrHaPt11PnvCMW/JcLwxQvaOebsT36TuMl4XPDKMflCgw35
	 jXdt5++PdOTADUx6240F14a5870alsxKSg6LqiKYfl+hoddzAbOcYSkX6t3eiScVRsxEE
	 BwzUCweki2WIePbgPDeALBmuJ/eKAJqvxd4YxnOeFLWHiYujNsCgUNcwILqKpvzHTQhqY
	 PgkQqNEllgo9IA4MbVrZU0YIkbUjqX58zbr+s5gQQGKsSZl1kj1JYiBHESwNTgtBh8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UVpiY2sP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA9B606A335
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 14:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA9B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UVpiY2sP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796828144;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r3od83KtckBRnEw8YWrDXi86naB34bJKKb1HJQ6ix8M=;
	b=UVpiY2sPGA4uvhx5igktj9OxgbZSCJ8lu/OGpnuEyfd4NCrBBDVINmJT3C9aXijep1RMc7
	5gcRLn0vz6hrKn29Djl8eYYcpPhxW2QZ0AzJknOGFoIpYlqQV6yQd0mJOWmRXXwndGJQ7t
	QjmtkHfb0DPZIQ1GfPqTuu0iYTO7qkU=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-53-kB_DO3DgP9yy4m4aG2P6bQ-1; Wed, 9 Dec 2026 14:55:41 +0000
X-MC-Unique: kB_DO3DgP9yy4m4aG2P6bQ-1
X-Mimecast-MFC-AGG-ID: kB_DO3DgP9yy4m4aG2P6bQ_1796828140
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbe8f1fe67so6983395e9.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 06:55:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828140; x=1797432940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r3od83KtckBRnEw8YWrDXi86naB34bJKKb1HJQ6ix8M=;
        b=OgNgeedO7ZHItVYlIAq+ECpzlxH56uoxFUr+D30448AyhdYDZKPGi0mlmIn4jUQFk3
         OuhJYL5hw+WBR5RqFqgYrl0oHgSMcdNJ8XhwvzhfH527fR5umSk+ch6K9kqYYIbWQghb
         7NDkVopUhtHw3hYiPttx0rQoklFP4adE6He7opHpNraIkx+Gn/GXZ+eF8OZEA2ciwjDh
         q6iCaWzhFloOwVzNy3/uX/cc+mm/W107Ocra5f9sA8RAyad6vC6XvovCuTDYvCXw0QiZ
         bvkyopZkNEvmLpOYBcfycfO9N3Oe7464zrxJP+J+zaTiomMyupl6z3nHo0xsF9xFDlei
         sU0A==
X-Forwarded-Encrypted: i=1; AL+hErGInfYTbo5mKn57EuTGNCJGmdns2TLzYYO1SGiRvTONT4+VKHTWoj2faaAYNQKXaHWXgpw8YvY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8REyLVZgmY8LAQYwj/sGkd+LzwsjeIUN7nRdpy+2NIEJi5jax1
	y4X1C+y/9MvW7dHfP67nrZMO4JpS1XM79ChdfSLFhYgA7yAXcc9LypR2Uym5uFgS4tn+l44zZov
	/W5KfWcoFDZuA3eYNTzOWaQI1BsXmuxQfORdcHQZMjhAdpocDRwHKJkMRgQ==
X-Gm-Gg: AZFdTZffje+dTMHVlMF8UfZ+1x6ImxDEn6O/uXb3jd+zbmjP1W8HN2n9uT38ahBt/Ly
	wr2R0gUN3lFXDIfs3He3FdmjySjsugerR/mbSy6zrEInBGRK63DP+6u0BWvc4rIiQGbKBSjhxEH
	gPYelFlMTVGtQbvKpXSxDKxsK1t31MxjfbORccHJ3EN84hTueM9D7YgrfsfVOBBhcplBw/IQFND
	8qDqmfCRL9YfTMPbNLfXKqV1ahZXJJtiYe14qWhIcabVN+Mos09WxPNYLCRsBuZUJ/WDCVLuSCY
	YhNxXDwglREyclUes5vM3g6cOMePCMYdtmgijxeKORHXATU+nirbV4NbUaUfXqRKqtpzn/k5+Vw
	7EK9Svh4YMEcCOz3tvo93hiAGr3ltJIdqc3jSJ/IQP2uQ/p9CFuZ2ehqPQ9Jtv64T0ALRRBDN5c
	UKAFaTb7X2/PlOIMKA7kyWUk3r8AJD9Q8Z1S0z7s73/i0=
X-Received: by 2002:a05:600c:4694:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc0ed24d49mr57680485e9.14.1796828139836;
        Wed, 09 Dec 2026 06:55:39 -0800 (PST)
X-Received: by 2002:a05:600c:4694:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc0ed24d49mr57679975e9.14.1796828139336;
        Wed, 09 Dec 2026 06:55:39 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02867144csm6932557f8f.22.2026.12.09.06.55.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:55:38 -0800 (PST)
Message-ID: <aac8f12f-88d9-40ac-80f9-3d4a18f6e8b7@redhat.com>
Date: Wed, 9 Dec 2026 15:55:37 +0100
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
Subject: Re: [PATCH net-next v2 5/7] net: dsa: microchip: ksz9477: do not
 learn addresses on the CPU port
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de,
 woojung.huh@microchip.com, andrew@lunn.ch, willemb@google.com,
 f.fainelli@gmail.com, kernel@pengutronix.de, idosch@nvidia.com,
 razor@blackwall.org, daniel@makrotopia.org, bridge@lists.linux.dev,
 UNGLinuxDriver@microchip.com, edumazet@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org, kuba@kernel.org, olteanv@gmail.com,
 davem@davemloft.net
References: <20261201-ksz-stp-link-local-v2-5-5dd1201d67c6@pengutronix.de>
 <179638565405.3146.5813472222670938710@kernel.org>
 <93ed92ea-e840-45fd-9006-5d71c4c70e1d@redhat.com>
 <20261209-falcon-of-uncanny-resistance-ef5e41-mkl@pengutronix.de>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261209-falcon-of-uncanny-resistance-ef5e41-mkl@pengutronix.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zFveZTm2VGDvgIE-_uVkzYa4PzZniLikHFeex64rzi4_1796828140
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/9/26 12:51, Marc Kleine-Budde wrote:
> On 09.12.2026 12:14:37, Paolo Abeni wrote:
>> On 12/4/26 13:00, netdev-bot+sashiko@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 4 potential
>>> issue(s) to consider.
>>>
>>> Critical: 0 · High: 0 · Medium: 1 · Low: 3
>>>
>>> If you believe none of the issues are legitimate, please reply to each
>>> issue of Medium severity or higher and explain why the AI is wrong.
>>> If any of them are legitimate and you plan to respin, please let patchwork
>>> know by including "pw-bot: cr" as a separate line at the end of your reply
>>> (one such reply per series is enough).
>>>
>>> - [Medium] This patch adds a new refusal path to ksz9477_hsr_join()
>>>     (drivers/net/dsa/microchip/ksz9477.c:1959-1965).
>> The above looks like material for a follow-up to me, not blocking
>> this series.
>>
>> @Oleksij: please note that you are expected to handle/reply to
>> sashiko nipa comments.
> 
> FYI: Oleksij already left the office for End-of-Year vacation :)
Thanks for the head-up

/me is green with envy :-P
