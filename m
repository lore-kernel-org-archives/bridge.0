Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607718;
	b=1IR6QuTMAhE20fFp5nL7r1HB6/Dz6bAMsBd7SSyvyLPyr7/Td+NTBRL0mhIJCz7wciTu
	 mrweHxAlJLq06K8PgdqwqIWIm/qL0RDayb9kvrVdIRYNETTYyPOjEQVhmUz9VP4gqHiFo
	 FAbHK0cUvf0ePzMjxv7jJ09c5mbRMnHOT0A6aWNK0hzB7H8fwOKGgMYEO5YD6Z2OanWpt
	 ZOeisFYtY0BShp++NZ/h848awfzBvjRUKiifABRebmtRdniE+jmROYg177k3JhPclZXh3
	 PqFoCnlKV5y0RT6jpf6YrpngpochQMycvhH03Vw4A4LBzNXq1mpbfphHh6G6BulHSOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
	b=shRKfy/neeOqJEHBwoSnc4xBowNYNgWpsMYlxQB6Nf+G69B+oIUze2e7UzuqzT1IXTSQ
	 /R8fXX3l0aEZpbDFQwNP/AfexE6SFHjIqC4csMZ0+aDboZIxq6vGkXJUdm0wu8nwhzxtY
	 dRYMblx8ygeMZ8bGXIW2/pNKgt66UrVmpWo1aLw/0JIf13/dHi3kGLHn/3ARqOdsVu7b4
	 kZvfOsve+069CEjjXIhryGgEq9noNZWvqYiPQrjnG1qCel/I2u6iOPmwoWRr4eT0q5Xp0
	 wIj0DTjzbSqbOY/rvVeTSZVbicf10BytLuXLPuOzH2brGyxvSk/aKQms0mEZjVHdBIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xjuP/P1J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213AD606A68C
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 15:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213AD606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjuP/P1J
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9243e459b1aso9940846d6.1
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 07:28:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607717; cv=none;
        d=google.com; s=arc-20260327;
        b=G3ho9CwnQx2I9pR4N+PyZBTOrI/zOAEaO8NI9xlmiNTHoZ3wFN2arn4syEeSXoAzKY
         c+x5jhD62e9vSg3NURllLKZ3urf1x8Qp/qXJqBQ6N/qr7Pt6oaWHOAIDamNKm9PjlmXN
         YBTflu5qov9t3nWvE/YH0ZwuoP/rfZJ/EF7hu/Yf+HiEQdvRsVR1IktkWtackD79E+ua
         DPb9J8p4zZK/KmpmX/0huEZ4KCuRZV/gib2/c93tCT5H3luud862D+m7PUX7VTFZil4K
         w4H4+Rmi6cWxCsi+AsBCxoVz6tR/w6BpNe1Lwp5YPsPgyy/3FLK9aH2TxNNK5KN/srgz
         0prw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        fh=D3gdgnMr61l5NwBgvr6JX/l/DKTXWu4BGnEGgs86SrQ=;
        b=s/cZJ9PoXFz3mgRZba6DmSCJzRHfPtivMw+r34xcdkRaMC7ftpYK3ywlpoR1wbCUSX
         1xvSKSrx0CI/AnABFAaY+xMTlV6mLOeBbFz+it2Z7NXol0gPnFbiaNxmbrm3XSllF3Ew
         a+kMXTPqJtJsj7D3HuyzkYXKxv82abH0/l/OKDegAeBNXsU6yphs2BeFv3v+u9y/IYlP
         7msTQmhhQe2usOokbIjeACbiIqTY35Hskk47ctSlC+E0BkxYSpjUWCUJj1QpryxIzmrj
         0JDG+vh7B8RNh2plWT2nnzU3uB0iJ7lquiY+bNB8O0iEEuLhPmHpJUM8RvmtlRipwKjS
         TicQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607717; x=1798212517; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=xjuP/P1J8GaCQpkZr8E2OL+WFpw0qvixYxLuAhijFMe5QnT67T6OCvBAN8+m8tzHgn
         AUigxhOG7cgmN880r8MD7m/AATp0NHFbXxIIq8RxaKGd/+8auvykXU4Q9FWqc6gYTfME
         Db40Xvo6U/EUlDPPPcPxdgRg5syz+zqyCdMJL0zBJOJrut8OuDcbf8sC8w9nmO+Mv71Q
         t7T1DoX0+OErXtCN//EKquUPIV890jO1CWRB23bnP6MIoWpRxjp65Xm6OIlzQBBLYKa/
         6Q5XbChb+GTj7DU1WoVNHoqiF6JgYLlAebW/ecRwEo8xtjtRxfDTje9ZonIwfqYWN4xO
         zrHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607717; x=1798212517;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=y1U0mM1uUJA3bj8hvmKYLYwo8/J8GT3yEBgwgd53+aU25yxdkcCQkejdNEtY56WFDF
         D2vWuVB5OH3SJENEey9elEdaX5e87Pwzaeri62D9vgAw88xXenzjho5vPi1Dd/2CS+vq
         WkZq+8xnGUTxmo62rFSxV6AqL05gaOEzzk4XWIt0QARlx9BYlTwny031nG8sODtESXZI
         /zfWtKu7yRCIW8VAX6G7DzvUvHNzm0HXDXAEcIvtxDGWNeK7vQs1NhZAI0hS8ywE5Imb
         7a2z8F3Ns66jIKsOxBHq6u9Qm3p2HCoriz2SfcgJKff8YrtMPXplqn1344zuKX13s24e
         piTw==
X-Forwarded-Encrypted: i=1; AL+hErExEsaE8Kn8xaMPTdhq+X33MSk3rF1qXcv0VTdWeMFoPtx7SFoB8axhbiiMYEkWYZpjwuqqPBo=@lists.linux.dev
X-Gm-Message-State: AB4q+uE5+XLo7QiS6iRRZEr97emVneS+G7rqxKux06XhfZprmq8h6Mtw
	iPGf1LGbeoz6NW1QcrA34HebAV9dvzzvH9AsquOMqNoC7Zux7MKeidsB9uahnLueSV2rcSq0VZt
	yzdqqt1oZJYTkiNoaR0flD5HvhgfUlEE=
X-Gm-Gg: AZFdTZcM9ijmuuggCyUlPwl3dbnSRPiK/Dx/xdqyP819fgtA3l4J4H8UlfKVNGBD32g
	UUbBZcx6g8aJsFqRaC2TrlelVkMiCW3AAr0EV/C0uGY83qO3vSClzQmRrz4p4GmQ4CkUGQEnV7+
	kmpzi5wuNHXurGR/g6hfcozumryQpxmYXmg3FS138+uwf2oGHJnvGSf2lE5a8ORvMH4LpR3vNFy
	cDXaNk3OjSo0nF0Fn2AQPCxpCzVtc9gTmI2IcDpOd7T3Jdn7ap5whu6xCXWIFuK398FYf6F4Kkx
	/79/JVmb2TYQl2SHhZ9zhTFrT2XTpRpgvqSp2wMQQnxexbWeaNJXcpzmSbmnWYIAoXxakiAfAIS
	qwNHOhiEbFLHFHn2MXAjVpTaaXC0gRLozmF5V/DfWXe3iJ/0BcglzNNCePdU=
X-Received: by 2002:a05:6214:f64:b0:923:c1b3:f9bc with SMTP id
 6a1803df08f44-92469a0b0aemr4140706d6.19.1797607717072; Fri, 18 Dec 2026
 07:28:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:18 -0800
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
 Fri, 18 Dec 2026 07:28:02 -0800
In-Reply-To: <179756854528.3144.17912419392224309999@kernel.org>
References: <20261216151816.29692-3-samsun1006219@gmail.com> <179756854528.3144.17912419392224309999@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:35 -0800
X-Gm-Features: Aa3M54q0D0IBacdCTCqoN03vF-KGh9zoBau-kVQwHEOq2Aj7dUjgkZQC1_OwJCw
Message-ID: <CAEkJfYNexwUD9ckjtSgas0yeqJOj64j3Yt6_0ptM2J=bSPnrrQ@mail.gmail.com>
Subject: Re: [RFC net 2/4] net: rtnetlink: Check request credentials in
 cross-netns newlink/changelink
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

> Could the skb be passed through do_set_master() to the rmnet callbacks?

Passing the skb to do_set_master() alone wouldn't be enough. Neither
ndo_add_slave nor ndo_del_slave takes an skb.

> If not, could the commit message, and the new comment above
> rtnl_dev_link_net_capable(), describe these NULL callers as reachable from
> userspace rather than as in-kernel callers?

Yes. Userspace can reach the RMNET bridge callbacks via IFLA_MASTER.
A NULL skb only tells us that the callback lacks the request context.
I'll clarify this in the commit message and the helper comment.

This series leaves the existing RMNET bridge checks in place. The
tests described in the cover letter didn't exercise those callbacks.

I'd prefer to handle the slave callbacks in a separate follow-up to
keep this series focused on rtnl_link_ops. Would that split work for
the maintainers?

Thanks,
Yue

pw-bot: cr
