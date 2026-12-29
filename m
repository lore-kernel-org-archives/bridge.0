Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557978;
	b=h5musfjpnmCT8iRf3WWfUWNk+5IUwScCuzITbK2/0YCyva3eWD7r+sd4zau+vurx05Ra
	 RxiVRHvrvmJYqIHn3VP/Vzlnd83Vpy6VUDOzQ7vOHayjBlJ/zQy56T6IOhCmhd/US2Wh6
	 IMZpyDF0bkLHuxviMq2hB0FbZk4fZoqBaow7la5xaWHjnfCuJbeUqGaYuU3fB+V46huL3
	 XsHX5NlNiESaSudWJWT2R/DVIJLX69euBwcUDGuR8wTJvGmyQX9ELK3RO99ihY5tPUXAM
	 vEufqSV7weTQ7+ngt2vclbueiK/kZkR/lIc9zEFqguoShHhrN+TWJiiCbxJGPqzp2fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
	b=D1bXBlXR3DOd33iiOTEv8a9th2AtPRGD4ZuM4jZsQyPiExSghXxavp6KDNou3goY88LQ
	 dROuelv2kZ5I1FoxoH/EO62K45WDLa3pByEbZ9yd1zPtW1QqSxZ4SlNnqWSVcPQ+ZTFba
	 QDyUhrgisM1Fo3losnTUuT9HJLdO6QpFCnwhhe8BvYX3kpY1FnsWD+kigh3kiaPVIbud+
	 uqCG9hvwKCaEMWc5SivYlk6TEhyB6ipu6dUIm9BgVA8FBP8eVZ6GVwuV6fMIj1ke2YeZU
	 QhK6iUg8FSGgWB4r6rB7vfYPenmy4mcVAqwqUYPW/TFK4Qju3afXcRR9/OShAW2I9Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="R3/2I2+e";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68FD606A682
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 15:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68FD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=R3/2I2+e
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso45401195e9.3
        for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 07:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798557976; x=1799162776; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
        b=R3/2I2+e3ZkmSMC7ia+tMoqPcjBRuP000iVqTB2VOqoxLNgArUG2ZYe2sWbNi9dx77
         VNB+8djfCdhEYmAS3wV3F/RDRpqGU+2JCIy/tWVYTqueRqR5L+Nh1A+TaXf5RF8zt9n2
         6BqYgT+cxy3nOxSbM9UN3VbsOr2bKFcwKPzlqdyuPPbSNiFCX8XBaza3YwusadjFvgKX
         JSJOC1ZhEY2fI85OWxCN4hA+ZD5nxz+s8ArNGxzpV1t/qswTutwfgUThDF5TGpb61R94
         IMIQDgiazwSQBjIgdSaeGmpJLjP4+aQzUv8Bio4vnDy8JmiSYGDW19dy3FJGQ4KSYDxA
         nmAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557976; x=1799162776;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
        b=r1VFVkmbOvo5i/Xwow8aULbvkMtax4XByCF0vuSksrhJbVv8m1/uUhl4vMLeDjcj1H
         tmE+3cRKm3Rx8NaXL1ChvedUOtWqn/r+tvMB29m7+I7x80qujU3QVfoO6+YcU02bpuUB
         IipIhCywrtblY2uc64fLCcL2aOp/TplaHJ3OjFrGzBYLJ8y9iv0fyKKOkTQMZTOSEQdX
         qW1KaPw8Y0xr30HltLhXK2/wG/jd5PKvhqE3j50qFrGKIVmsD8pM8rIrzV/2o7zqOuS7
         8uhj5Yrtq324GDiH+7RgCi5/2IRxLhtDFF7g69STxq5NX1+vQU/mc9tx7bH2swo5UlJ0
         Cz/g==
X-Forwarded-Encrypted: i=1; AL+hErGPCkR/QySbc/8Edip0Epd8ayt3x3GX5TV9LNyh/FTsKbWJMGuzKbyM8urtcwPrQoXEjh1m/+k=@lists.linux.dev
X-Gm-Message-State: AB4q+uGPBStvJoaf2BZ8q3wC37Tj3+65kmja4Kuzt90XAXIDt0nT6auz
	oe/829Kp2xoLisiUI7eIGvTrCAk0/WdBpnljKnd4EUYJA0EB2zMI2bsiUlHKRZRoV2k=
X-Gm-Gg: AZFdTZdcqArol79zD+VoozEm0ueD3omGS6h3lq0xXiopzUKVLgObIbBbR8kQ9C7Olen
	dT5D6cXm3FOcI51w3OLmPDT1esOzlIBDAxdGDxu+rkZybDj8N2cBCuFe1BkvxE+NyW2imygjTU0
	wahemDtWVoH6FmwGKv/3JDV6YnjvD3564lvsVz+SRjChEXmoWuHzW0owBTtxQ3FuGgEYoq82HHx
	uJDNidruU2F1CoepnmKZLU61pUuBE9NQrjag62HoM2tiXPFaAUodlt7XYWu4biaX1slUYuIjSrQ
	Y01ssZS0xSBz8iGkv7HeXNsYiLt6U0ikeWGqegOPX5HbOTODAbpQfFCBu7iW5tZJfPRTsZtWXR/
	4sf8vCFUvk1L4oExKKiwM5H8bL830tyRZvwA4sS6jbGJMSmbV6umribYVu5e7PmGdj1+d2EbaMd
	ci48grMq3Z8Z9+W0fZa0ADx3XnNpuIiJiDEhtp6dih3jko/1PC/5XxUTTGeEhtc1Upd4r+r/qEP
	CwCn8+BnQPWYFigJdB+gTLNyhN1pAOvrSrsXZN9A7flwBVJve4LAH36LeSbHfBHJ1G9udlNix0r
	/N6eJV00miSzsCBUE9qybcH7aGoStxcWpas4PSgnMj+igh6xRq5qff8=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr389086195e9.20.1798557975912;
        Tue, 29 Dec 2026 07:26:15 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm809288765e9.0.2026.12.29.07.26.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:26:15 -0800 (PST)
Message-ID: <16aaabdc-44db-4410-8944-9b751d3d371c@blackwall.org>
Date: Tue, 29 Dec 2026 17:26:14 +0200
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
Subject: Re: [PATCH net] bridge: Pass STP and LLDP frames through the LOCAL_IN
 hook
To: Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, horms@kernel.org, jiri@resnulli.us,
 bridge@lists.linux.dev, karol@lacina.io, stable@vger.kernel.org
References: <20261229112549.769437-1-idosch@nvidia.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261229112549.769437-1-idosch@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/29/26 13:25, Ido Schimmel wrote:
> Frames sent to the LLDP address or to the Bridge Group Address (when STP
> is enabled) are passed up the stack on the bridge port without
> traversing the bridge's LOCAL_IN netfilter hook. Only the destination
> MAC address is checked, so any frame (e.g., IPv4, ARP) can bypass the
> rules configured in the input chain by using one of these addresses.
> 
> These frames did traverse the hook until the commits cited below. At the
> time, frames accepted by the hook were re-injected to the Rx path with
> skb->dev set to the bridge device, which broke the kernel's STP and
> lldpad. This is no longer the case since commit 3b2e2904deb3 ("net:
> bridge: fix per-port af_packet sockets"), which made the bridge pass
> such frames up the stack on the bridge port.
> 
> Fix by restoring the original behavior and passing these frames through
> the hook, like the rest of the locally delivered link-local frames.
> 
> Note that BPDUs and LLDP frames are now subject to the rules in the
> input chain and need to be accepted by rulesets that drop or queue by
> default.
> 
> Fixes: 56fae404fb2c ("bridge: Fix incorrect re-injection of STP packets")
> Fixes: baedbe55884c ("bridge: Fix incorrect re-injection of LLDP packets")
> Cc: stable@vger.kernel.org
> Reported-by: Karol Łacina <karol@lacina.io>
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>
> ---
>  net/bridge/br_input.c | 12 +-----------
>  1 file changed, 1 insertion(+), 11 deletions(-)
> 
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>
