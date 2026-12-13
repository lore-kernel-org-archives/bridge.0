Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128141;
	b=gVfkDfXcTpDUONoPaZRO5GHTQf3dGlVYk7mWKqTvmVmwYiOeeyrvh/8YcRmDmTSM37Xm
	 f4KyHQrpnKTKJ0zYEnpMhy4YRu0qKXV+FgpeRSg/b5Lz4M1MctehqT/KMoIo/3WFWdzso
	 9acS+634ztS+K0W6BIfpzA1GAhFBbTXr8NqeRVEw89LJwiHBRD4UlmdfUbS4x9mA2dyqa
	 hILxT22jCr9RLyc2atQjBFJdsY+Ksue04GW2PgdzkDXtrgd9XdN5scOabqUELd6WMNESD
	 9VaCnPiA7JbVzw7U5pdNB+0ivTR02MAZZHQQ+noRfoJofNKIE/MUZXmmQQ3doXympGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/pJ3fclUtJuZQNcopuYgbdoQDxVIRYxBCmSX4vQCQ00=;
	b=1DGF+zRVdN5a8qcYR14vlw2Dq+RhOjJ6tqxYgkm+mSX53QRfHIRFxcJRrIJjoegmBXH8
	 wq4lBezS8yvZ8yHFryMao4Cg1N3hx0y7aOSWNKKS4VBo/nm/PKhOE4y0M14R11mE+HN7X
	 hhI7ZRZ97280XAXm1JKOzrLYaUsNtzGThAmMJ4AJ/5oRCdT1u/5tOsmbeHVmEGE3LaUcU
	 3Dj6w5NThtV4TfQ/q8oJF3dPWla+R2PJ9auwZqg2iqVlvkSE73mlrtVt/VpTT6deiYHY/
	 VnVu8yq9Sy0yEWyiycWLTP9RG23nn5gWergmCH0RvwYkNGSw/NbDKu/brQtPYhG5XjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogn4g90Q;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B47606A325
	for <bridge@lists.linux.dev>; Sun, 13 Dec 2026 02:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B47606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogn4g90Q
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2717590c88.1
        for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 18:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128140; x=1797732940; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pJ3fclUtJuZQNcopuYgbdoQDxVIRYxBCmSX4vQCQ00=;
        b=ogn4g90QZS5YwFmE6xWn9ygfoW9pYXKF05msrE193VCSup+V/LqWbGWyFziMKuzhR2
         gcvaJDbXx227LwnR5G9B8OGZO3GbXKaP1y1Zwyp5NaJJS0ILyA8QtEC0CBr0ouyn4sBm
         0UwbYG50Jq7tsNfb6vO/JEzDHZGVdo/oDIOG7aibNeKAR4TTQNNdShQDa4VwfkAFW+32
         C/eusuFQbAvzz86CwsuS18GSjFpiU+54AJhWig88X4T1CTfQ5s9TH7pVp5VjidRooXkJ
         mZSMACMI4tumQi/SZc7qDAnGpC9o119uhEUsNgC+xvcJFbNs6opBtysbtQ0ujbShpahU
         F0IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128140; x=1797732940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pJ3fclUtJuZQNcopuYgbdoQDxVIRYxBCmSX4vQCQ00=;
        b=uZxk7BwQEXVkgPYh4+J6S50LjFl0iNWVy2PHT212Iqm9LwtPW3BDKSqFf7JmDXdlrV
         xqcysXVWLxsQRxfDB5QxCv4sMRwEh+6QWyyOmHXZnkK+P2Vn/eKm8Dd0MN5puj4a6t93
         stHeZQV9jYBrL5i1T6w4SxUsrn8eGpi4++oEz+YkDowMDsOvHzCOCZ1vhFpeWy+F9uBG
         kmoT/oKQ3iZeNkkhVKmLVEkXyRu0sBWVZYnyn0ZuYI9CTaaYcYBJ2UYyzZXKDZcaJ6ZY
         KTkSfHsEGSLUcnKI09q2NL5whgNOwby6uoTIm/1S+52QzXzj7QeN7l+UrsLih2zlQ5n+
         hLLw==
X-Forwarded-Encrypted: i=1; AL+hErHFpfr6p6htqxv2lHzEhQ6vEj3efKuFqNTHNbCnKJyAjthVvgxajLjRZZRiUDcP6v+K72hHypA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+/PNJy0oioxHkPvrFeusz5uP74cw5g4JKCU+Jl60qW2cYSRqhb
	KgaeErksEV/hAbcsLWk2aHYlKb8D82fXZFn7bsWZBLFVRkU0wvVpswqX
X-Gm-Gg: AZFdTZdWBrpW9v5NpMsM+kiDW427cRbzf36n0f1qnwHfSw++vtSTgnVmqwE3o6q9fWh
	Od8ni+7K95k57SOQExlFeT9Rvqe7y/0x0og0vHTa+I89Vchxtf9LLByg8JV2zxS5E5PLyWzvRDs
	euDnTruU+KMEsjPSf4BcfOxvP8UHJyRUP2i5FKxisWFx2InNi8VyssLlR6ebl/MwsDSztf/9tr0
	x5SlUMy3CJ1rhO8gZ42qapi5BDkqxX1TgGRQeJkEyDvlTltWv89i7dwyL2xdUi6r5H85etzb6hV
	2XnOKV4kPDcWejpZ0v+N0KVS3Oyz+IXlACaKVtEFTu2YQBR3FP4t5pgVuMvmn8Uyc9pJQoOKt3C
	MWlRXGJ1y39jffs9KV4lXZBTzRq4+4xgFH6c2NvD+ZJiXTs+60MQxaLtVUCbs5YR5pg8/xRGgcP
	IgiYBg5LrlCZmZ/q9+LRn5phSlKaikAVhoIDWTJvheN2ZPp+1AFLlPLeZrfe/tWDk8zo43ncZ+q
	39TbhwiqWK/OjfX8Oc7Pm8lHzHbAEnih9h5XIRBTX8lnXUJXCtOCLrUqPOwJ8PoUijmBHpj9YHV
	qjHLveqR6npktbQhjCNnoQGbTJVfEZ1U0TwO59iSiMVFnfCDnWwa60CSoN8jY4TaMeOcPDvA8vJ
	5uLxgWtvDIMh8HKM4HtDDOHc=
X-Received: by 2002:a05:701a:cbe2:20b0:1b5:f642:c9a8 with SMTP id a92af1059eb24-1b621bacb86mr2053531c88.24.1797128140283;
        Sat, 12 Dec 2026 18:15:40 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm9945163c88.7.2026.12.12.18.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:15:39 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: jiri@resnulli.us,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v5 4/4] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Sat, 12 Dec 2026 18:15:38 -0800
Message-ID: <20261213021538.989390-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179712404832.3136.9283087684890856251@kernel.org>
References: <20261212010142.3570196-1-koralilgun@gmail.com> <20261212010142.3570196-5-koralilgun@gmail.com> <179712404832.3136.9283087684890856251@kernel.org>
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

On Sun, Dec 13, 2026 at 01:07:28AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Would it be better for DSA to mark frames only once the bridge port is
> actually offloaded, instead of checking dp->bridge? Or could the bridge
> keep the hwdom across this short unoffload and reoffload?

The bridge cannot tell a short unoffload from a last one, and the stale
hwdom of a port that stops the offload for good is what this patch
removes. Marking frames by the offload state in DSA would stop the
refusals toward ports without a hwdom, but the switch still forwards in
hardware inside the window, so the other switch ports would still get a
software copy, as the changelog says for the src_hwdom 0 test. It also
changes dsa_default_offload_fwd_mark(), which 19 tagger files and
dsa_switch_rcv() call, so I would keep it out of this fix. v6 keeps the
changelog text on the window.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
