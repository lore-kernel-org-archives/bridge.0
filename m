Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251798;
	b=uW/VJFIz3pgDjKdTG+efMfgOVxMthkIcd/O7eKCagnyEC/dol3KBNieAplx1mhxtDMq7
	 wWx5a+cAdRjkbUILq3o+ad7BJlkIWnUCmiLY0Kk3r7x58DGaqIN4SiCia7d87TJVyMWiC
	 7LErNn8rroqPwz8Px3KVGJ2N88IC3A/iUTPokoD3PDoQ7nT7lLnK9dbU55/tnH++73OWG
	 Pe3O/a97e1caV7nmB59ZFMDZw9InV/IbDHkJRjZ25vjdihW5XFhAULVRU55eptvLB0pbZ
	 cgkqFs7QtWRWSySeHlO3JPwfXmpIt1W7Gv+t8kRHvbIGYQXayJxWrRkCVjz/Ujln2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0YEdiEv4P/Jw/vSpFbaGNh1zQ44Ry0OdXU9pmeNoycI=;
	b=CHn2g3Uc0qBaKzTn3LsoYVxcA1K2+Es6Sc1xCzDCF3TSAYkWlINEt8aUhtCl4Bik/++1
	 TjfAeWbzOLP1SboYfe9rd94Fb4UrbK5FxAWcG0RIyMYFvupHa4HI9Ufk9GXXXNypVFxFu
	 r1cLCGn4fEXL4VJ9HPFVO8Soa/bh6OHa03xL7WH5gvOGWU3pYRp0BBU22oH/6txCcy3mk
	 Xf4HpPad7Y+o5XAmshiyPOnbgkQO5/eMQueIiPYWGsm+gryccpn938AcpOiUa+ejfqYXl
	 6/plNDYH1rWihakzrxVL8GCQBkGGz8DqIYpBph2Z8M9/JH6LFtbg64TBKSngogq3WAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9AxF9y7;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32DB606A32C
	for <bridge@lists.linux.dev>; Wed,  2 Dec 2026 22:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32DB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9AxF9y7
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so455134eec.0
        for <bridge@lists.linux.dev>; Wed, 02 Dec 2026 14:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251797; x=1796856597; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0YEdiEv4P/Jw/vSpFbaGNh1zQ44Ry0OdXU9pmeNoycI=;
        b=u9AxF9y7SbfgdKsYywOeLA7hba02SwNXS70MRiABd+d3B53J+AD4Y6a21CisXOL82o
         XA4xh4IqGQaY62M1uxPLovZHqCpifUvalLKOgiDawvF8Sb9IpN8EqTaNFSUe9DIgFRm8
         zC4j2+7ET5icUiFdog6PrdDjdsQvRZbtjpKyh8n0dNRu75bgl+KEAR/QDmQ+MnUnpo3X
         3Cvt1sXxGfyoywIgc11qrS9+og1z6kZxlTuZW31jLX+AL5z7kcdHPqCZp1AKO3VPPvep
         mXnCwwLegwj3eFarGqS3/o4dcHO7q8n+/pkLPxNfUyCzsOrUouggH2SK7/1xB1Xs8dk3
         QPbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251797; x=1796856597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0YEdiEv4P/Jw/vSpFbaGNh1zQ44Ry0OdXU9pmeNoycI=;
        b=sWnbNoGGO9LCAPmhh02nF3RXjNeryZjejkWl+l3awjmuoBEpMvY2jPU8EzV8TX86m1
         hmSk1X9lTfQVygcUJYsXlPfTaocDhTTt9KsDDju3leS2xdPS2rgEpPhJzGkPka3uHeyW
         NXR4oIEkQgz7HdAhKet8Ujw64KBggkwDIZtOhB5oA2ZjpQtBRH22yQxT3S+gsKUc/RUi
         /yc0jkC2B9POwK3xmHpiKSFYIi2Q+/FZj0JH+XlgA4OcvfoK/XU86J+q2msOBkqFsH+S
         hlpu74bnUDu6wbEg4S/7FesczO09x2Ti5C6/a8DxdMqI99W9N3adCkjkSLn0jq85aMiW
         3Nmg==
X-Forwarded-Encrypted: i=1; AL+hErHD6NbhUR2Smf4wzigo3rXsioRFyYB09lpMK9gxqEJrvMakJ3afskW1MuEGZyH0wx8LnWK3ZNM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9nxERHkmnkbA+W9TFC8+agDz1+xlro4gDu/9FShSfB5Kq1YWMH
	fYVnNa2bd0iDFgY67vxHRh73zckxncTJtdXi/9aZzsSEHYodKcYFS0Qg
X-Gm-Gg: AZFdTZedqWNu6QSCKdGyu3qvO0ujS3JPp5xI5nUi+w1euTl/Du9xUDSYoRDcozFDeJM
	P5OFFRFhc6GfbZ8vicu1TOoh9GFzNsDwjL74JxSR3PrjEJq8bSCY8yOUPCSRNqcCGOKRE96ktNd
	RJwZHwJv14GnHmZzuyH/Um01X7g17evcSidpjrnRv80PRcCEIQS7JtmqAOJoAeX3ZmlOCZnQ5Hp
	A0Cpsi9UayBAxOvs+UG57owaTdB34GByBw1kclvwb8kLNmKOGHqfwinh56EU804PxBU143zoStd
	w+W1IJIAU8VQ9jLqWvfKYC0wFXrcaQhQ1KKhAXV8e320qoBXqj+W8XTssYpiyC1g9TDCJxtQqjR
	byJ+nti9iaqXFyJDvF/HxOPu1N3vqXIUW8mK25eWl0N5Qg9utVXBDJbmp4Zwpvx4AB6T2iKJEAr
	Dh+EsxlXgOwdPKvCL4ZNV44mW/y71mHHnN9xfF3hGEPQpV6h/wX1Y1G0z5JYPWKs/Ll/ItgSFTc
	BTG9u/irZe+J+ERzoxwLlqEIZRFdBby++dmPYWTN9ZZ81biNq6x6w4kWn1PVaVzcmLqGBgIcJlL
	st9iBMnygTKZeJ8TtEWcG5aN3r5SFzsbVbVqVAyaam7hrkhD+B4Ln21LL+4JuTv8oZ8BzlobqYr
	z1A==
X-Received: by 2002:a05:7301:d819:b0:386:f332:951a with SMTP id 5a478bee46e88-38742c4d066mr243496eec.13.1796251796724;
        Wed, 02 Dec 2026 14:49:56 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm82367012eec.0.2026.12.02.14.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:49:56 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Wed,  2 Dec 2026 14:49:43 -0800
Message-ID: <20261202224943.4082164-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net>
References: <20261124011639.990261-1-koralilgun@gmail.com> <20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net>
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

On Wed, Dec 02, 2026 at 01:38:28PM +0100, Daniel Machon wrote:
> This fix caught my attention as I am preparing a LAG series for
> sparx5/lan969x. The issue reproduces on lan969x and is gone with the
> fix.

Thanks for testing it on lan969x.

> Sashiko flagged a few issues. One of them is a new bug that lan966x can
> hit, but it would take real effort to trigger. Still, it looks like a
> cheap fix.

Agreed. v1 makes nbp_switchdev_hwdom_set() skip a port without a
hwdom. With that skip, a port that is already a bridge port can get
-EBUSY, for example a LAG that is a bridge port when its first lan966x
port joins. nbp_switchdev_add() then keeps offload_count at 1, and the
port never gets a hwdom. It needs all hwdoms busy.

v2 adds a patch before this one that sets offload_count only after the
hwdom is set. It also reads the hwdom once with READ_ONCE() in
nbp_switchdev_frame_mark() and nbp_switchdev_allowed_egress(), and the
commit message describes the receive side of the LAG leave window. I
will Cc you on v2. If you can run it on lan969x, a Tested-by would
help.

pw-bot: cr
