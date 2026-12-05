Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438761;
	b=pVktkkPqXm8Y7Fr2ASuEKgKYHKw8uTTWZOW30+Q4YXbOJCXyyAOe1NsWsJUg627c/kHO
	 tSI1Gt302k7c7WV11KDlmPwakMh9s9tKHeSBzwBhBMbB3N5ebgK7/k/gZ4nSqrnMLXBbc
	 msxJYNuot3W3pYtQvN9m3bnq7We+rq9JOY1or+hHRFzQyjlARwTqfqL3kjaUUutPEc2tc
	 kWuB5f+nlTj80SuIbeZHD3ipTA/UkNSVFSxAViME5QhjR2cxd4nZyIIo9Q54n7zi0XZOU
	 KD26YjLY2sMJiiZuUlUPhmHPfSXgDapNnjKkao9OY1PkVd5NfLdyKcKfUECHFx1a/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BFri19nyI3akBFQVqA/Gco13e7nS+yLA/Ep5bL1utSU=;
	b=vm/dwd70pHUUmBOAyMDO6SnI2bzIgpIsMQk5JjtSNSRINyh8vrhbO/QjusyILE5ah1dy
	 34m160FKHaqWKu38IsaXour861/EIQa4ey6xHeSr+JmfR2YvdOiKg+ufMe2APL0zKh3zf
	 nKqYyarKgcMmSRhU4X78/e/mqAJ4QrR9EfMhLoQb0OgZT63VZfY8sm6pPgr639VUEgy73
	 FaClweeBmrCKUFsaaP2mIYUOf14ARU7XSUrOVQoxNQ9ZCdgmN6AXOdKBsOdN8+j2XYuY4
	 /Wt8t70eCdanCxAgGzU7OXlozI3P6Kha+lbb44+VGFjXzwa9iW6EOhEn4KngPdSVfqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G+Ug/LuD";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1537F606A322
	for <bridge@lists.linux.dev>; Sat,  5 Dec 2026 02:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1537F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+Ug/LuD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so1117836eec.0
        for <bridge@lists.linux.dev>; Fri, 04 Dec 2026 18:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438760; x=1797043560; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFri19nyI3akBFQVqA/Gco13e7nS+yLA/Ep5bL1utSU=;
        b=G+Ug/LuDsFOB/t7XELRlenyJR+8mj+QLDiEDTCCBZnyZeDnD+idW6wlgu0aNxfcWh/
         FTS+7M/7V1NXXwHXZYqhbaWiono4fPxCOEWh6cAwCdCKqUYj3M3cQUQU598yG5IbIGzq
         XHpjhdLBJh86WZbDb0jip2gEbO74Bx9ZcbLcj+dY1XZ6ZtJSNlE53bHznXTr3lVEmRi3
         P9Zdij43NZQjSCpb2gWkKROhTRVOD59PqwGnAflmSXKL0GvNAg3UKr8vdB9YJEMGlsVD
         P7FKwhFVtRRIirurPNG8Wb3F5ZASD1Jj4URXIcTuRVr1DQjEMrQaa1Jl3boHQ5uuWeG4
         TYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438760; x=1797043560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BFri19nyI3akBFQVqA/Gco13e7nS+yLA/Ep5bL1utSU=;
        b=cQhUlA4tzm+7WN7G0XHfIblhng+4zxsPlbDJ0a1VeC0zfPQxpA25fTfUcCe73ffGlR
         2FJaiz7TasxNGXn8wPwayLpyvy52O6R15op5xRXuQlpOH7k+cWQXKtP3gN0XScnQyuXX
         1JaviXhjt7azI6V3S/kswOg28nKcC5jCHHGMui8imAZZJjkVyCWnkjqhiLbTZ0l9Th2t
         92A1qxqEo+WHFo9w6daFdTC1lcI20TEJjgFVHmTt2ON3ug7v/tJJXwoXOPS6nG5oHp/r
         6rXPUxUhPVp605nElmm67aAk1TL8Ue004Rvx6zpkwWEYoZIh/afhgrbW3LCUSe4jL/dE
         bzcg==
X-Forwarded-Encrypted: i=1; AL+hErH61Er4BwNdJ+/9NMJdL6NPm3pDNWXZ9qC5t/GviHZRNXeYNB9RoQxS/Z8OVPLZ2kBQDEmt6bs=@lists.linux.dev
X-Gm-Message-State: APuU4Z9cK5dzpMpYTsiQcfSUBb9OLp4spEh6L0/2RUPYEBFvTT/OB+hl
	LI6n2iEuARtjYN87aXF+X3ZUvB078oAlOKQI2TNMWhNhkQ215QgC/XMj
X-Gm-Gg: AZFdTZf4C+ePASuOmIUkkN2E3g3/FoJ0eGiONr9SzrpEUM+Jvg/z4omFBOHTkNLeiZs
	FLwtB9blonrje3nr7puODwb3snCjau1I0+QXWUDIWrkyKER96oRIs1jqJMBb55TqQL5v+hhM8Uz
	uqaipS1PEZgogUxJSRCpB29zPYi+Ooj9x+oEG2AXenBlGcPSAQsyrcTMY5ZKhuXQuyEUc5IKqiW
	+jsTZWtnpixi0MaBbitYKoQp6qB/rnrdVIM+uodKLRcIgPT3zL4RwwumClgyb0rEsIMYJR6A7U4
	3IxC67wC4mRqPQmc6GnCoJwrwWVDKvu40DHPvpJRcWVlJqUS0X4tcrSvpdjDJfnxuQLKFMH5Qe9
	df0tTQQ1JZwHrkYH4/AHZoVR/Ys5qOYAENZefzK4JvUJmpfdVOyh1Qokhn71oCzlT3l2be3xbnT
	HwX1XAqC+WwxKqV5AaVQmMepxQd6irmu931CGWrMzpp4tFfO91LnkRaQ2xz2D3CKlG95czQpMKS
	MMS6aaMwexUU5lr84EAgJP5Sno+XfOfV1y+qwgTVqu3yA0blVwibYuBhiXpZIv3NLhO5Rma3lhw
	FAjVbmROE29NuiP8Oo34NuyZ5aoDwY/ZpLUJOAsJBsiyE+mVOLiaQBkxTPxmtvg2h45ciOo3rmI
	M0C6AsEG+dlMX5myZVBKg9R4=
X-Received: by 2002:a05:693c:8311:b0:36a:1709:458 with SMTP id 5a478bee46e88-387521653b8mr3450417eec.27.1796438760086;
        Fri, 04 Dec 2026 18:46:00 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm13758195eec.19.2026.12.04.18.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:45:59 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew@lunn.ch,
	jiri@resnulli.us,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] net: bridge: switchdev: count an offload only after its hwdom is set
Date: Fri,  4 Dec 2026 18:45:52 -0800
Message-ID: <20261205024552.3649719-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179634406142.3146.16588048091797797302@kernel.org>
References: <20261203002451.517879-1-koralilgun@gmail.com> <20261203002451.517879-2-koralilgun@gmail.com> <179634406142.3146.16588048091797797302@kernel.org>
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

On Fri, Dec 04, 2026 at 12:27:41AM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On rocker, this patch adds a WARN that userspace can trigger,
>   and no patch in the series fixes it.

Agreed. The changelog names the case, but the series should not leave a
WARN that userspace can reach. By a read of the source, rocker can
already hit the same WARN on the current tree: when
ofdpa_port_vlan_add() fails in ofdpa_port_bridge_join(), bridge_dev
stays set, the offload never runs, and the leave unoffloads a port with
offload_count 0.

v3 adds a rocker patch before this one. When the offload fails,
rocker undoes its join state and returns the error, so the join fails
as it does on DSA, and the leave has no offload to undo.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.

pw-bot: cr
