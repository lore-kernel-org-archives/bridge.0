Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798735400;
	b=xLy1QxZvfxFNx6hRF72/vFWCZ82tMOZdnsQMJ5xfns1wONANeJoMWxDwxYfFaeAiJ/QR
	 Y517EwG4iCFF79b2QulcUBw2Z4mT0WRztaPQWPKJfxQoAtmgBytyAOjBA/o8VhXik+GXK
	 4oyWhrJi23XPjlIEdH9OkSTqSrO5NCjMP+YlTJq3QIvUwemJcZT3Bt4+DxztqNmBKBOMP
	 ao/FLazvyf+LXnN+9mH7MUgQ2w/EiAqAZbSqj/yK9wjEYAJjYrx6q9nGxkXUybAXOc16a
	 K1K9slpxD1O3QD5wffRYhyBAdPtR3mzsvQzZOgTB0ndP89rEY1aRJ8eXPM/bw1gGycw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
	b=3lDIewgmT+gn4tzjDUlk1bOyQ4zOXkW9JraO+lHwk3RHG3mbQVUhl0KBgFxLPVhJwph6
	 zQyfUIMpyemzmwnozPO+thP3OUlRPBjSq/1QVbwwax2Zwq1cyvmBtdB7ix1uCdrIWORje
	 yzdWb/PEVP5aR3Z6tSCTqA9cIyIDpR7e2Lo8dQw6L8abbfoLQA7TKGcIErpceovMsRGpG
	 4lGWbe79lBiA0yWs/h5E5Ds+V1tCt3+ISoHw1JnzjfTIXbRBMGJjV6Yg3t6znrt4f8YeW
	 bQoEjZJCYcY3Qlm9azmg481ufA+3lcv1naTRFj8jhf9TMVWNqbhEW4RRMJra8oOyi6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmPXTZTK;
	arc=fail smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4AD606A683
	for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 16:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4AD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmPXTZTK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso4437322f8f.3
        for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 08:43:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798735399; cv=none;
        d=google.com; s=arc-20260327;
        b=VoMtk3xePTPegDhmM5sLNoazeS2PTXr8cv0jIOyR7EznZ1kGrILwvkPcrO9bcHQ9Cw
         TXdaV2qUzGM/1qLG+FLIbInfvuM/ka5ABQDtIIKqaXXxKM14AtQPhWWoMpMBYGboCfwd
         CEzZ06nZB7rxoOZreEloUALX6g8HH5wCuhjHydIunXdkB/lQxTEEZuMHKbRYDIOe45Oe
         AsvRz3iKV00RdHwLoAzPupSUV+ffkVHsjHi6WckTJXNyGVKwHi4QuSFZJ8/2rG7QILpk
         RBCscNry3c1sUX8nVxUUtAmZwLGB/KL7lGBh3AxzSb9nW1VGNRJpv+XyIgb1m5qbopyA
         /1FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        fh=avCvZbEwqT7Aja4p92oGffkbsYVwAgIkDj63ZkLM7Z0=;
        b=rZjpz4QFEI5g5ky3eVcBMGP/E9FTX5gFSArIrb3tvCljT+2Dz75pu+bQaiRMeX2wAV
         ID93HqPrHwKpsVb1rLKlQukutTf47TzPL1Q7xM4lN4qPM+YCMRWIm+UReRCXkvHFzcwX
         i9+skgOZWT6aIh/0ae4vDXYROt7KMx/jbt+pjPs/lxsi2TLxLNEbbLm59xp+EnMPb0/9
         YWh5EbIP2nb28hPahO6lxmjj7qI89kW4uRksMZiqk53nrRcNtPuqofrpCmJtIWWAWeGw
         NRwk8HBUcEeLCgVdw3/vEGtwIUO/J8HWHRSm/mQrb8YJfGcsRo27KKyVXPxAqPOrxnH0
         mGnQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798735399; x=1799340199; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        b=ZmPXTZTKQ7+sGiGwIJUch/Lj34+ZcjSpOyhUmX8ASJ4Cm1lGr3Cu/3iyXWreGzJHSs
         aS6/B9wwepFzOPkHECoGZi4bHRc7fFbLGFAZa9R3MLX3/II0abAx26RCdxysn5NLY4Zh
         AyzCApfp9/BqvlItdSX/tdjEnLv7YBrtkIvr6UFkN6QisLEFJ0bOvj3tXA8yIT7qTCtb
         1I36xG9qxgFu8UbfpGufYLWB6CwXlgmOCDL7j5UpNF8zMtY8cLXbn2GZLoZzqxcnsSXN
         BYVvrQHvS1pBSS//cV/d6sjf0WzKmMxmnBvAR/6dUVm7h9h4g+QzQvs4AyJW02dZ4b/H
         mbMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735399; x=1799340199;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        b=MUgCOQSdFvP2JjLlPVV/fP4A5clIJVEQHi+Y0nwT2F4vX9Sc7h8Azo5iPaXtwzOPN2
         EHpU5c73Ds3zTT1r2prYLfy+BY0p2WHdugXkRgJ8TTYTluoi1RO8/neeYEqi4K4+Q13i
         3qH1NRGr8vof5Ytwx6um8nlXcMdYByRwslpfUIzWXL/qn3a92qik5fO0enK/EfyMbBMp
         BT+uq/WX2Ilg7aFFvIyMxkIvnRf6zrS4+0ZDWk3vNLNpUz5Kxg2f29SZfesUI0XrPGhp
         RXTRZ/3YAn5C3P07XQBVhMv4WDo9y9+8ju6LeD5H1iDA6P+D33I+lKprNrYLpFdUr3zc
         8I9w==
X-Forwarded-Encrypted: i=1; AL+hErH5dpBSdkZSykocqigcLnLvoGDqy3r0j6SpvnRtCf35MU+2ULUUeVNizz/m3S+RQH6UAFvddu0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnf8nMbKrQJxjAgzRe8jcjOco8XR4vcF8kh9Ug7fAj4MMvrjnj
	4sDjCTSl/ORtzimfZBOt3uBI29jVCUAowrDQgRQx2Fds1V31SwKcX4gmW62P9PrM87YgDi81RBP
	PRwzr2EvXYO/DASeIovH7taZFmvDEpVk=
X-Gm-Gg: AZFdTZe2S+ZvaJBZcSsvqUnlGO9/P+CtCUPrabfKAs8SeQfgnZ3IQfbpNrMUmew3Rwf
	I14qubSxracPXxgjCzrzvo8tPK/eGsFf8UhDMgtb6M7ywyJRznG731MNMBuu42q90QEaoUvQZx7
	IjxhfcfM5Hpj3g8EdkCB5K7buzGTtD/hjEvCbp8Jkcqsb+SULCCBJb15/zE08GrKUsJBWF2xwHO
	IzAxnaeNBYc3E9akV35ApOGQ1M7ZM8OajGNs7WgmDkH5/dpUing1ta1HUt0aZM3Jjv3dvRKlGp2
	syv7E99Ik8LDDJ6IgO72gMHUCBiYjLCi9WFo/+3yeSUXDSuIba8E0418dATXeyeMBKhjUsUF7lw
	YgIPzI+aRODiCyC4Izn1HujCh7OrHintwx3Nvh7YS8FnZuquPK77VyJiqEnYUBeP7LUYoAUJLWT
	xCKzgnDbjlQnFs
X-Received: by 2002:a05:6000:2881:b0:4ef:b417:8a8f with SMTP id
 ffacd0b85a97d-4f00dbfa333mr40893606f8f.56.1798735398777; Thu, 31 Dec 2026
 08:43:18 -0800 (PST)
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231153734.410780-1-shirzady.1934@gmail.com> <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
In-Reply-To: <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
From: Nima Shirzady <shirzady.1934@gmail.com>
Date: Thu, 31 Dec 2026 20:13:07 +0330
X-Gm-Features: Aa3M54o8R6EIlrLeB34dERPbfkr6jvu1C0aZr1aRCCGwFcXPzHMQ8YGogfemDcY
Message-ID: <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, bridge@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 31, 2026 at 7:34 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> No, this is *NOT* a bridge bug! Sprinkling these orphans in various
> drivers is absolutely the wrong thing to do. BPF sk code has no place
> in the bridge whatsoever, this must be fixed at the root of the
> problem, go and fix it in bpf_sk_assign. You can check my bpf sk
> reference patchset, it can be augmented to fix this too.

Ok, the root fix belongs in bpf_sk_assign, not in the bridge. I'll drop
this patch, and I won't send the OvS/macvlan/nft ones either.
I'll read your sk reference series. Do you want me to try extending it
to cover this case, or are you handling the root fix there?
I have a KASAN reproducer for the bridge case. I can test your series
against it.
