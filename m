Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846649;
	b=3MISFBPyZ3NfDrV1mjMDQBj9bRq7gHOyzh/YtpvMV44OAd27PBe35dJRwCEiibyLCizy
	 TmrvAg0Pgg6JyBM6S2O0bEd3qrblqogYTF5K2oYrbMspma7WLLB+Il0iWumcdeudeywCR
	 bT4A3QoETE+3+DjPaE5uc2co+vI1kwLomHYeeSNnw/gtGTAsH8Mc3XLTRmt9bMZLeuwVf
	 migMLVlLAg0j+EQF5tHrMuuX1JeUdwA2sUFbjigEmO8McBaqhtI+JfKKzpGs7gsz8rCoQ
	 fiIDmrpGf7wtIpQuITOygwmwGuvmcJ6jw1stkmJ6cJDMP28icAbtLwRvduSDbvMR8IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8b/Klhcen8gydllCOy3srcMztMhTRel9UbiLLKakjt0=;
	b=0m530g6HONMoxYIHje2L7uZieDAclza++fLafJSpF+eZ1QEyCbynYdUeWtIEfi2NZdBS
	 sBuhNLCGEZvXeqreDGyDyypjMNV38m67x/3daYhlnZmtXjTbtdaskFzWJI/SKcnFxRY1k
	 1a2+B+i7kR1FODLNyvlZcqf+4Jg6rbymtZ33k/q7xuwYaPFvd1zLb+4I2URZM8RrnV3Jb
	 fUzQcyQWwU5iA8DENdSORhG8wUhwo1MPfRs8K6SFQgQov97dmLuR+vUfqnnXfS1bAjzsm
	 eydo0oRm17elnRROUwK0t+DPXRZQaUPioSZhvDqW30s06XkmAvSojCNeJaL8SDC3kDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O0J1VZ2j;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B073606A323
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 20:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B073606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O0J1VZ2j
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so729489a91.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796846648; x=1797451448; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8b/Klhcen8gydllCOy3srcMztMhTRel9UbiLLKakjt0=;
        b=O0J1VZ2jlFkiY8w1Im2yo8+uDD8JtMHQMZdcx1D7jOcDjphBgtwO1qV3U/Yk7X33on
         wMw9Eir5R+v85wz2gT9FkWgNN9sfDCSC7tXp/Tz8O+uEwkQhobM9f0GQOQ7cTwVG3hBW
         ZhS2lnpwscC2Z7LlxMXNTD9NwgHdXK/rmLFYFRIrIoy7VuMMOmlOEDiT9RFl9XjBUYbn
         HCzmB5uyKjg5k2CQjFbxvyOLfg9AA05t3L3iqFr6ohAhipqkwerh+N2w6F7YdRa+RDJA
         +IZD9gwj0VymDkdu6fCwCQGYPTW9hL9vx/K+mqCkkDe1UPKta74gxoVgDI6LK9CX8Dvx
         nKtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846648; x=1797451448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b/Klhcen8gydllCOy3srcMztMhTRel9UbiLLKakjt0=;
        b=oe0XL9m6+eA7lS5pzJ/r4JIWLKQ4lAzznw4sW6z9XoaIrEJ0BcXMlIsC0dYJFHXgzD
         axiI6gnpEUBMBgXcfxPJcwEAxFAG0I4sYzRzJg+RL1yNUy/NsDTIeCtYEbX43KArBRbe
         9RnjW4iJSsKdoakUv9dcXV9SZxOjcYw3h17mkagK+TBQeG3qg6UQh1VTOQfcTIV9fq8J
         eRV4Ch/Xf2JmGeVG7s85NSO0pq0n20ueykg+4zX0KoynK/NQf/DiHMWDNq4vuqch1Djc
         WtBgCRwC5kcdJZo8MGtbQscTiXBPsBiM8mZUey0WWui8yNu+yxLhYi1QF46htamWOXUw
         UNBA==
X-Forwarded-Encrypted: i=1; AL+hErFh8SuSRd+0UHS0cD/jZRbR09LIyapqLple6KFGes0UsKfaCNwE7eDDrPWiFEYBf1Pn9kKKpuA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFzYEJVdhoPTExZv/kwVfTPyQGaJesn9RqnNEMvgjU5V3TH+DcS
	pssEjuV4wWg7TiH90CJVWFJu2fsaeFlAY26ikB2DCwlSgm4za11EyOP3TXtRjweOSQw=
X-Gm-Gg: AZFdTZdOeAWJil9DBF98owTblBV9WAKcS21gd8id5T+2Y/jEWZ/83wFz8kCA3xiwRkI
	8MJk78yQLNS0cg4fvUFyMfaqM39kImpoW+ltlAC75rwxUoboH4CNvWKto0MkZ3rsMoRNjBKt6Yx
	sXTUshExCxzvzLS0cnnutigxMIh/r5GDlVogYjsMPC0QI+soCdMFftuEYh+CoO+2iJy2gL8fH1a
	cGSyHTRo7/v+lFsWfGb9SNw3OLI7qSx6is3ZdPNkRibpBx6SmNW6Q7QHpaRuvjnrhf2SN00kSxj
	G+QNNU3e000mopSVcCvx7ASNlGRAFtQ8fBFFPTUtj2MIevjVX14XeDb6gfMoQHpTyLOHOTxFsYR
	fCHSZdqEhXKK9A4Qnta2AlAOUVh47Xwc/Ltg3XaAu4eqnNTh02X9T7gkCO7b/IWgf/s9QYm8KWv
	nrD0UZpEVa8Ud110/z0v4H0NHBI7naCSgq+bt66dc1t4fQYLdwrQ8dbBlHB8Bgj1xp7xME5lIFO
	AvbL4EvwpnaXCDnvfB8KAAzzcy6mInOWW9qrEGL1CoyaC/m2TRHcY1KIw/2
X-Received: by 2002:a17:90b:5803:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b86f36fda7mr3617795a91.17.1796846647962;
        Wed, 09 Dec 2026 12:04:07 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d398a1bsm622880a91.8.2026.12.09.12.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:04:07 -0800 (PST)
Date: Wed, 9 Dec 2026 12:04:05 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, Ido Schimmel
 <idosch@nvidia.com>, Nikolay Aleksandrov <razor@blackwall.org>,
 bridge@lists.linux.dev
Subject: Re: [PATCH iproute2-next v2] bridge: fdb: do not truncate the
 brport ifindex on flush
Message-ID: <20261209120405.40dde986@phoenix.local>
In-Reply-To: <20261209182919.3045778-1-dave.seddon.ca@gmail.com>
References: <20261209182919.3045778-1-dave.seddon.ca@gmail.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 10:29:19 -0800
Dave Seddon <dave.seddon.ca@gmail.com> wrote:

> Keep the ifindex unsigned, as ll_name_to_index() returns it, and send
> it whenever brport is given. Reject a value above INT_MAX, which only
> an "ifN" name can produce.

Maybe better to fix ll_idx_n2a to validate the result.
