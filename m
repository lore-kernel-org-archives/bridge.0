Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560526;
	b=LjeVEPz1M/GfmXb9qINpHaVQo6Ye0Se2PB7ePflNj+CFIKYge+I9sG7n5KneAN40bdRe
	 EJ8khqnSq5b5nyQmtb3M8VxgvzQtiQndr6lFQNps1t7PMMrHn+DOLSnEno8nyKuQrikzD
	 hSjUljQ/KSSxAvtqTf6SH6VGo3pmOfuh7lKHPQFhpDBNVnId/cB7/uDNzws5X8Cx6BjqY
	 OcvVdaW3/YUFA0SdCL2t13Iz/lrBFswZx5gzkZNr8dUDCEA9ftmqruSwjkuAXuaE/U8lL
	 9Add2U+y5IqRpr7KmnxJfI8Fp9W8puqBH3sFJOo17S8Kz1XQtTRTaYL/6gWH48Whj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
	b=d7PmCK8EL6NDMacjK0/mFHFUA56RGJUdpq+hPLwswCXRCcSKhrP1uWAASS2flhqwsiBU
	 LUzIjqyznxrBN5wa/SgCJ1SV7JBuSVQKcdM40S72woDA011zw26/18ORI7NJRZszr5SyS
	 F1ZTSAPg4jDgH9nsJt/k1Hrd+BZSVGkXfZuZeHxjYcpPF+G7cr9RlUINFYzaKccZrnHUo
	 0dc+alSFuGMmCH/V7zYLiWlbxfl0KyHfBwVIoSnYj45V7S6eWIPz4x1uvcFw5AbMHO6Er
	 QaKJGzOk1LsxkS7ADD3SjsQ0xsuYFvJyMFLJBMgCwnac7TysNPtcj3p9Nd/o8J9rfnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCxZ93ab;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2294606A31F
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 16:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2294606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCxZ93ab
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso4029044a91.2
        for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 08:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798560525; x=1799165325; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
        b=wCxZ93abjxjlwpzxrt9MaTR+KvTmA3/CJaACidadCkvTqLDN/Ug2D8CxoJWHnNAqEw
         mky9iRmnzQhEcO3dADsJnnWxSBMyUB1vsW/8d0bJKeJiAcZLKbls25anz2V2TCwWb0fv
         kqkAfRB1Msob8EuWyU7htIPdswsrm9u8PXcnc52UCsaU5W7pm3Xk4MhvCGsW4x4yXmbr
         nYPvw2jI3C6zQxxN6wIEeH7UJlmm4Z1C6VrS/eccMEYXoQX2T2pXlNnJBGBV2KX7wSVm
         RtQCf3K6dnBB5ZIBJL8xdSGhLSJXt9GYTRW6zW8NsZV0+UOXYGG5frwylq7vqG5uaYyW
         vQAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560525; x=1799165325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
        b=SoWcRsdrhtncmOy+cHVCuVM7eDSkF0o8+PVnayHcvO6/AkaBQJ5QdddBG2C6lIyQCn
         k8ZZzuP51d9pLbI7c7n+1X+gXJqTLkh4uxreGjQP1HEiyjIRZPJr48dMMwftaR141bOS
         jTXk6RWEitHkAJ1dt6fiuiToDGDeEWhFR+UIGk3rzLpdv5bv13yJDPAc2ei530cTL0PA
         bZLSNJlbpKP4lwg2kMQqiO7hsKc2Zjw15XwiKrMObA6uSxAfGsUK6SrmvOjVn1kpueWi
         4/iiorVO0aVXJaeyOzwstv/qHXcspDnyLgs/j6/YLp+t42/aHSd29FZe2Co3LEvSjvtE
         Xlcg==
X-Forwarded-Encrypted: i=1; AL+hErE078sUE1b65SudfM/uS0JpOL/YP6R70DT1dmXZLvNDty3nxo8VT8JDgJiHy90E1gOafT3izW4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGTwTsr37ZWYRJ8if9ExKQ//mX1K4qL7tZdmxu3KBbNbQeXc6yO
	ji+SiHsM83COvEi+YviBPRSaVkrCngbXxwIDMiu40Z5A/CJTnqK82psf
X-Gm-Gg: AZFdTZcivkScyl+oPAVf2y0kIffLANjawa/8uSSWZeD6oyXy68PIX51Wa6s7ZdLOPXD
	sNwG8vFKKPRFd9NmDR5aUGPRHTS98aIUqjGlRs5YRH91ylS8p6lvthHriGSos5jO3d9ymZaglAX
	R+HbQPtk1WfvmZnZnw95vp6xPAdjaNc+IyS893sIqK5KoGWuexcAfLIpNf2pIN+ubP8MUYrxfSf
	3OLn1CFGejbXMIPAxSuIc5jKc2/5+VRWVIAuL8Kn7QUzSbUSutlcicfmQ6P9Zuqt307pv5RffhA
	kKXSR/7LVibwycSf0i2lcXAv3ZJqexEk+3rXbHxteqRE2gGNj9FGJjdkdfLBsV8WcA8T9bL4Bm/
	ypNWgb3Cg36szD+9ile90Zwxueu3v+Vr3MVhx0WbXRR0sxc7zlgwArU2RRtfCFcpg5H/gPc910X
	JXAEJQFqjhBDnROu30Nu+zJEUbHiiqKcU6WL/md5i/+6wbI4K32hc2gyjvngtrW+VVg+fDQYxQY
	4e5RwMqHJv2hRtcGMSbuwZsfLL5ehUWPitvkh1VszeYYEGMHWUcx0h9AkzBF6HkX/+mi5slp70z
	dM9PuAghtpNdXBiBblT7kKSfQlSQNk1golOt8iorDePu4L69zIc8qRYD5V260HLnew==
X-Received: by 2002:a17:90b:35c8:b0:3bb:dd01:61cf with SMTP id 98e67ed59e1d1-3bbdd0162fdmr16201587a91.13.1798560524947;
        Tue, 29 Dec 2026 08:08:44 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm2288843a91.1.2026.12.29.08.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:08:44 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Wed, 30 Dec 2026 01:08:36 +0900
Message-ID: <20261229160837.1126-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
References: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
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

Hi Nikolay,

Sorry, the changelog was wrong to credit that approach to you. You only
asked for a more central fix. Adding the header in act_mirred was my idea,
and I should have waited for an answer before sending v2.

Please drop v2. I won't send more patches for this until there is agreement
on how to fix it. The bonding v2 should wait for that too, because it relies
on this patch for the receive side.

If it helps the discussion, I can share the reproducers or test an approach.

This reply was written with the help of an AI assistant (Claude).

Thanks,
Minjun
