Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594044;
	b=bqpJn2wEXMcHC2L5P0geOR9BhswUIdENadLAu/q2zaEw52pPrT0uLAJJALsy2Zi8/VjA
	 ju/0umJCycJWvGWEcVUlgTTOkPZlYsCw3rzd7B8wELLlY56oUpuQ5Qxj/2BYjjVrxoLnK
	 PIRqe37i5mvW3jwTAik7a7iwx5Tw9BcDf9plPxPgs6hdD231vGDG22SWTMK8+dShPb7al
	 mNtW/pINZb0yyx8YUMh/swpumvtot/Iuppl1wBBKILUZvNvm11pY9CgYg1cpQTn9qlIHb
	 69eqA2Ysp/FS+OUjr9a4JWwAv0ADarQTeBYp9nACFYMKmaw3/uBdXQeDpAKD0r+lEKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
	b=KP938iKzEAxZDB9rhi808+yeKeniXvJUgrPVlZu0O12CPI9omjy9vZ3RG013950NSN1q
	 2vtM2+mb6rtiNXhPcfhqkkwuQ8Mqj8mb3vnTw6l8npIHdy5k2JVVTf74seNGs0DHHZsQh
	 4iYilrFAlYZ1WskTcK44LnJKkUuG8ZZwdxQLoDFZ00/NPnpfTr7Gl14xkHItgpnbvcp2D
	 1jY1eSxPriIFEWaBG1icNq/nj9XyY6naoX59j+3UIQOKbLb3GjMq+g6SrXWmXGMot98Yo
	 HyRwnJFk3P6sy94dxflCBz8AaNr+MzzfXKAGxycPx76H7lnn6uSXMZrnyD/k7Lv4jWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTQ3Vqu6;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A259606A324
	for <bridge@lists.linux.dev>; Sun,  6 Dec 2026 21:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A259606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTQ3Vqu6
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso2533471f8f.2
        for <bridge@lists.linux.dev>; Sun, 06 Dec 2026 13:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594043; x=1797198843; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
        b=WTQ3Vqu6RWjBKde/w3ndmHSWmUpedIzXrHqz7jgsYP3xpNRXkCkMDP2GFjA3YOf4wg
         eETAlel0JzjPs3D13BZGnLc6hGtg/EiikEHxwax7Osn5qfk/Icy9yR1n9MBk7bA4hRpQ
         Cv04FvDDqXr2UCpFsb9MuDP3wsuy+vFOw9T7bzrC95fT3c4VMvJ4nb2bMQxw0YsXjwtF
         2WR+7HFI0/i9bfaTXwQVu+zDAdgbmhOysYt2BfJ4VBFrH8SkpChHt3jJtxVtPhooo0Xm
         lyJQuCp20E01AIm2nWz/2YD8vqoe7hcbNQhsitpwXmz6LGEaTN+ggyu4Uw27k4NLYFoD
         zYkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594043; x=1797198843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
        b=PnkjxbEtViXXacOOkBVINx9hBVTrOnGIqr3YCRh4KMLkahK+woYSuEIAQbgE6TBoKk
         iuCVLFQ6eC+aOmUsojzBiJyB/2WACmGeN7sAF4xuklEfsnZc2fLI2JLnz8QKK4qWDICO
         U8XFNUSadyBXUUNc1DQiWBlJ+rbILz/QO/QwJIt9evv1fdvZPdideF84Pj1zdx7dLtFJ
         jQRZfrmaEQUiOcS9pP5I4NTnDp490YmFVkEn3SVGHk2KHhsUMc0DXh8kk/L+oKa+hCHo
         nc05lIEuedF/UTooSP/tEJZvEb7bagzMCLRSDS+GIy/bPCR9NraFzew03lmS72TgJJhj
         zmgQ==
X-Forwarded-Encrypted: i=1; AL+hErHiGOhV6RYx948GPagrT7Qx4J85xAKbk78jVi618IyaOUzTwGAWxLJXnZ1eEin+q+SOw6NdXSU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/rg2T63spn7FuY0tcNnXSnOXWP4PY0IU+PS18BsriKyvZlOrwY
	lyonDKFDD/QfmiP/gzM1dZG+S9B13zToLo89c5lOKOfS6ExD1PSnvjs/
X-Gm-Gg: AZFdTZdcRWymDN5TbsK1yDQMznYSthBc4OYWxhOSz9y9wU3ScH0KIBkd30yeBw10x/k
	kl1SgxRHtYRncVtHpExHiCNE37QPjPNu9YfxvElev6ikQz8drCJCzug6XZjprtQJgNqAdMHwG0i
	uNG29lSrFCVmWZvKS0LlO32qcdKuV4IStW4Aaj90X21IleLaQCXdbvZc+JzPuSJ4ti0Lv1aXK6x
	fmlbz7w8RgQhW0qEE+pdJPoZ4193ANUoejVwQsnr4EWxBq+NCVgztx8jxPLh8bViA8QnTn6mnh7
	wvFSvWQfm7HYhHmIoNp2px62xqe/yhviFTRkAUMuX/xMOFz9Ks4WM+bQQx7dID98JhFeMZE9tCz
	Q53/zRp4/nH5+j0Em2HDrocwK2X1rQsM53sXOGinXsSOrDxfrJRb2eNA2DdxQuNntGhp94mHjTn
	LgNLfRY88TvN7Q6wxvplS+YWsV4XNU3HexjmY9XESkaY0XRONQ7UZyNixLgKcKAHGpfL0U7zjsC
	raCdwSeDDN38PU6iKKAzUp5q/DAIteogqGZAUt1kFboAfWluoL6ch2lgBdRIQq7f4zrJeCuIH7P
	WoQ30C4VsK9C7zCtFkEGPG8DtWZq668x3zow8RRXokPpp3yus32MgsroEEYVY+cQnT7MGdneeQr
	f
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr173854105e9.28.1796594042752;
        Sun, 06 Dec 2026 13:54:02 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm372300585e9.2.2026.12.06.13.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:54:02 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Thomas Walsh <thwalsh@redhat.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bernhard Thaler <bernhard.thaler@wvnet.at>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag on refragmented packets
Date: Sun,  6 Dec 2026 22:53:54 +0100
Message-ID: <20261206215355.93487-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206193504.256703-1-thwalsh@redhat.com>
References: <20261004212429.3648-1-parri.andrea@gmail.com> <20261004212429.3648-3-parri.andrea@gmail.com> <20261206193504.256703-1-thwalsh@redhat.com>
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

On Sun, Dec 06, 2026 at 02:35:04PM -0500, Thomas Walsh wrote:
> Prior to this potential commit, when bridge-nf-call-iptables=1 and
> bridge-nf-filter-vlan-tagged=1 are set, the first returning fragment
> was untagged, while subsequent fragments contained an 802.1Q tag.

[...]

> Tested-by: Thomas Walsh <thwalsh@redhat.com>

Thanks for testing, and for the report.  That is the pattern my
reproducer shows on an untagged port.

Pablo, Florian: the series still applies cleanly to nf/main, where my
test still fails without it and passes with it.  Is there anything you
would like changed?  If a resend helps, I can post a v3 with Thomas's tag.

Thanks,
  Andrea
