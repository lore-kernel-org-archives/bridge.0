Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798751641;
	b=H0evBK2OIz8hvs6X/OJlYEJef4lME0nmcjb2203qaolX3znF1K5dVgHhYt0ZyoQSgurn
	 4glw8LTd4zBSvUMZjNZNhWFsjsqqAgwIcQSyIAg1BNy6jlsXlrs0Ud5AHLKPrZxebsqkx
	 eO1o8OFKM9VpRNsyz38p4H+6UuLDIpl2sU2N7NgDSG2V+pEC5HWE93TsY9pLvPj9Cknfv
	 nvLkVlJjVAcmAAP3OnTlSBXgCO4prHIGIhcHmDpQUJvy22U03S3uTcUytB1ofM+Z5e9Fl
	 h+nvt7Jcm7lIa0ToarvNcXH1jyt0UJKFTfkx5olkYsfeTLqCrjLLt/es31R6NwAVDPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
	b=qWj4MGFQcDeT2sjGS6PbFZSXoSY2QhpKxvrG4HfMvOImnROlqRUVE3h3ZobmKcitJp1l
	 VxhWLbGnXXxynZ2oyXwdsmuSFsIxYwQTqWSOZpLxTu8/Ud4kLRZXTNIaSdR62tSyA3xOA
	 tVFrz/rBJcIr8an0+3v7r2U7Of0fBU5V14SPmg67Wv6eduN6KDkq1RL60ygT92M5gVcGr
	 tkjBSdLgYt7bxb935Fy4OpDPJT5L1oj0XzK5JhmO0dMeufEuEzKDiFt/zkpSzW3tFn2hP
	 M4q0X2qJaiYxZ9PRq8cjVlI7HjUtFHm/w+PdkLWKpMoQvC8sKepqzaFjGl5PIAU8JrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ym6tJsZ4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F171606A683
	for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 21:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F171606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ym6tJsZ4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3895991f8f.3
        for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 13:14:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798751640; cv=none;
        d=google.com; s=arc-20260327;
        b=Fpn23tWzycZnLAx/QjpFCi31rwhb6QwUis6LRl37Ufs8HL0rrb3/XWEaB3Aurkf0Ar
         9F/MWKyvvkFRZBmMWpBeiUGXu/X2tJ9he6IcP4TTgN+MwDnCQhY2BPhZMjizYSP6sJk7
         mfVkBOjw+kAK6LUtI34cY/6zmTNyTGJey2FGaNarlAcCgxS4yS8cRHUSlSzzXkRuisCq
         qtIsTedXbwTc7kW53Zr6kVDnRMAu2gXLwlNjXw1nPJcKEHrL8AC2ZGLUiWi89lnupPIU
         CjjjKHVvZMPmILoe9ShKEY7ZVv6deBFMknqYtdtaj6dobJDZuMUrx94cYAFeWDNl4Wg2
         msXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        fh=baB2+jY+KE/y+l2T2mfFtG5PZz1y8kWJD56sTECAP2o=;
        b=qM8yU8Z0C7yX8B2pN1Rt/iCJjg4GAM0bJkKky7nk+J1TtzsHJXXduDh+xo/112S9tJ
         czappxDZDnZShN49eXmOvNtDJvtVwcMVJGyuCmT0H2v9ZDn+VZdYATZeC+pI5fJchFC7
         ZwFhUSrzWjtk7DNAF2BkqtOOkU2ExwaJxQ7C8eFpNNDcirVd/wnH5cOHKGLkE7ZxUvFR
         aS75991F0t9e7eflFXA4MHdwxXpNOlTnyIGCSi1ktfwAHA4ZHJpmBrdTe35lTPycWn+p
         rC2ZiqeIBdsNopfiFFqu3tIls8yO6IgOZc4iGlvwlAZX09CE0oib1N9KO9V72/gSSTxx
         CYMQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798751640; x=1799356440; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        b=ym6tJsZ476w+oVwM2TRZGAMTW14lseQ7BqSPzSbveln5HrD+r+CgM7UBXswKB0frwJ
         9s8Ci6ioJ6L44E3vpUJTjbRHVL0sWb0PS4T4MktFXW4lCWlW/1OFMQ+jiOowibv8Liq8
         QLWU1xLjuZ09jXvRcedlcOv6c44kV8HZILDiililXchJ2iHqZcudmzS2it9ly52NLfRr
         K6ottNM/6bKD6Y+tneLjpEBtSkd273wiI51xHPsh+uN4Cw5zEFUIFSJwVYTzPK07QTzq
         36iHFM4JO60l+WiK6F+6EEK2au79Dkl0PKXHVjhiVHQ3O0+sDT+Yxnt/J4GH5i9H4K+v
         wt5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751640; x=1799356440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        b=HZ22jtE8Pb+diDTarepb7LmQ8/22IMR92V3BIbIxjhobHlqJDO1+8JnETrRWT2z384
         pe4XMDqOR1kNzDMbaNb7C65M0dO1/NgbR8mF4xadJc+0PftU59DlOPlJccm+9Sr/LK1S
         e3Iug5Z+LZ2UpOeG/4CzdzDoYW4NTe/N7o9BtOFrV6wiVK6IzjKb8cEFZjrqd2ZGkBUz
         0mMigxR94qzltgM8fnilR163sjX75ViN4V8ymjmH1DrIOtRqMXAUHefWiUZf2aGegQfa
         pwGpfIcQLoAkoc7kWMQJZvrM5vQIzklT6FTB4IAGYYXBw8sWYc+N5Rt3vSbeQMwuPalX
         crCg==
X-Forwarded-Encrypted: i=1; AL+hErGR1UnUpLJMy/x0J9wGIwl72/PGvFxUxKVlze9rxdHHYSTGA3W+VS33GKtu7625YgCTAV9GW+Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uH9W67145zqU1xN2fnyO/h3/H+J1cdPfRnXGyKXsIXZEnLwgchW
	QGYQw3tV4Uc0M1pPOmxkzsHbe6bNgHEl/ZQ1nFp2iJUW5UeCH4rC59JxYu6TkKMheOC2ak/dvFK
	PwIaYSHinMjkNOBPq5U+Qh6OB86xDhEU=
X-Gm-Gg: AZFdTZd0T0HaoGKJhPtNVzxvqRzz5lvYGy8SRKcA70tn1kdw5R45Ylh4k+iE6qj8cAt
	WSpvlLqOuVGOvhT2XlB1HV74v1lB/aIoJtvoHHZFBDdzpy94QksnuFbOGUjddZ9Y6gJzHxd2JN+
	yxBhSnWfrLr7mqSeTPUumUP6WPp2GL9qAyScumLMTbxvqa7zZIvZ8bB9ZTVRsFHs1Sy505M8RRi
	A6Asw9JJ18dClgWeDTHMlU3aHzPnFi6hKvBNN3FRaMZAANeA+TobHS0kJX4COC2xwPgffxr42ZT
	oPPUkmgsIBmvuMgOdwP90dDO23cA6g9rc22JJIN2v8JaVZIW3Stj+2T+op5VgLPrhatezv/tY7X
	wMyRtRtOD5eHTw51aKVuTugf6sIiD/bhd+RARRkgv/UawMKc35rlhQncFA/sofdB/wRRLhPD24H
	R7aRJGoKWdmCM=
X-Received: by 2002:a05:600c:a0b:b0:4bd:cdfe:375f with SMTP id
 5b1f17b1804b1-4bdcf8b1b59mr471307105e9.21.1798751639474; Thu, 31 Dec 2026
 13:13:59 -0800 (PST)
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org> <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
 <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
In-Reply-To: <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
From: Nima Shirzady <shirzady.1934@gmail.com>
Date: Fri, 1 Jan 2027 00:43:48 +0330
X-Gm-Features: Aa3M54rHJqKIN_QRccIT_DkitODCKmJzTGnASSTQhrQ3s-nz30-981y1ag01CA8
Message-ID: <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, bridge@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Jan 1, 2027 at 12:10 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> Feel free to take it over and finish it.
> Note that you might have to go with a simpler approach and always take a
> ref in the beginning. Also there are many special cases (e.g. GRO clearing
> skb->sk) that need to be carefully taken care of.

Thanks, I'll take it over. Get well soon.

I read your series and 7ae215d23c12. The listener ref was dropped on
purpose to keep bpf_sk_assign() off the refcount path, so always
taking a ref reverses that.
The borrow-then-own way has a lot of escapes to cover: the redirect
and netkit ones in your series, plus act_mirred ingress and egress,
the forward path, and the GRO/clone/time-wait/syncookie cases. I think
it's cleaner to just always take the ref so none of them can be
missed. The cost is one ref on assigned packets, mostly SYNs to a
shared listener. If you'd rather keep the no-ref fast path, I'll
extend your borrow-then-own series to the rest instead.

Which do you prefer? I have a KASAN reproducer for the bridge case to
test either way.
