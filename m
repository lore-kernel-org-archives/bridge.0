Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366489;
	b=njLRY6hRUdbbxvWNADyj03bYlE5I3POiE5u8e9EtOTg9V3tEI63ulqziADt0df/qRhGH
	 uNCOdwILLWbZ+g1I87HLy8ZcQ0DRuCgXUjOzGEGhmoA3wpEQ/8uaoYEKq1nwApxtgRbah
	 jGu1f8N0stKD4myFnyN5jyKYkPan+7JGj31wWlSBWyWzAD7WqoONVsUql7F5Uofl/tYgX
	 bdEYxff5X2B1sOr7+tEa8DPokYFELrfV7giiGQQE/fSO3A+UOTDI8VVv8m3wb84FQfCj6
	 aSgraJqKcoIohgLy6WOWxJzz+6vRhYBsuMnWhddtJup8fakQI9Gs33NpW5SB6+Ojxbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=I4OJZlq4aC5eKfmvujL8nZl1gDzaNEgPkwJzqH9X1xn/lOyWBXvjkFMEK3LVjxOPNn5I
	 mkWrp2dp/BZZaeJcwB2lPfGF4bQ42PEPT2zbQodH36T0qpxyhzylVLB5x82Kyqvvp2Fud
	 ZbF1UZfQpfK7L2D9s/Ov7RS0QkzHmQ9eoxgK4EF+J2BnbTkO68lOGypjJhPd1NTLWA3c8
	 3vGpGc6TV7wUHZMbtEf4ebHJVAgg/T6fneAIQT1tBkN7ZIEi3aX2BPpeRRVhpjxvnQ9H7
	 LakkpKji6RkEKu8fv5I8yOgPLmeJgP8X9Z2vxW8f0osG/LvnyHEcOf31nwjy1yWaJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWGE3KSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664AC606A31A;
	Sun, 27 Dec 2026 10:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWGE3KSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D1321F000D9;
	Sun, 27 Dec 2026 10:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798366489;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hWGE3KStj8SLGNeI9hYwfp4tqMiy9SwE659J5+4YXlXd/rVJEbXC5yJMjVBpUPGbX
	 gSmLDXWexPDlRgNgKn8m+PmFpKLLL9+5Rt8F739Sn2CKoIOYKvLPt3mAbre4w5BN22
	 n5fE5kDhmPwtWk/5h9/60VT/YMg1q52b//NcTAKt2FanyXesMCHFOJdzfVXheROHXF
	 63Wnyz95ZoxwnWC6ZFwAcgwanZ9yPtjrXgqq8qQScGHQ4F23Bntz2cZryOrHPgBwPM
	 6JVk4GVhI9BmY1jvoZxCtfMX7Zf8SCxu9nQck1sKf2jpMqBsDLshkSnp4NNkR0e2BG
	 I4p5SleaUV4kA==
From: netdev-bot+sinfo@kernel.org
To: admin@wizle.tech
Cc: Nikolay Aleksandrov <razor@blackwall.org>,
 Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 bridge@lists.linux.dev, Vladimir Oltean <olteanv@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Jens Emil Schulz =?utf-8?q?=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>
Subject: 
 Re: [PATCH net] net: bridge: switchdev: continue MDB deletion replay on error
Date: Sun, 27 Dec 2026 10:14:47 +0000
Message-ID: <179836648780.3287.11083850667735695721@kernel.org>
In-Reply-To: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
References: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
