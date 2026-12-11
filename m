Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015776;
	b=o95ucH59yL2k+yrYoccIvV2DcE6X7UL/u2806s5NVWmpkPb/OfmQOA35Jx3Jte2exZDk
	 6Fegfj/szJXawwn7S6w2046nSJF0MeyzaV4xUNaCM2QhxbQ3eYLWgyM4VVLRqEFeUy4/h
	 usWJvcrhpzZ0/bUhFqQi2O1qT88QJ/uXKx+35eRb0UlY75Kw4MNq+Io5ksS2M0LYLz2Nr
	 oO3uh0/qhbxYgSE9rf2Z3DDSShZLzY0PtnhfpLMAoFWa1LEi4NW1RcjZUOPUHTIm7GWRz
	 M6pMl9F1Q2pDAjNkG1sDM1e56yg31rmPbCC5CDhPu5jdPSe4ziCzPXJJ7EdkJDYOYsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=uG2SG6SB3Kj8glUfkhHXIZ071MK5IIhOk5reQ64EtXRKL/ST3JCrd116vFzQnXhZRbUS
	 8zFJDVsGgpQ63tc2WezLbGArNOjLNZvpzFUM9qHgxSDC8Oq0qVQsRPyTs28S9l0J5DSs2
	 QfndoAk8tkDTFtJUE4j+pAlYQ1PmHhpdAbflz5BYk7ayRnzDoR8BfbFR9NLJ7i1dmK3mp
	 DqzqrF6aSzp+W9Vy3/PI7TDjt09AjtRrEJ7xHvJa3+8twfiGiemt9vw4k+meZVaFIa/QN
	 pHjp7CJU8mo+mHpWdm7AeZsyR3DhHjtBM2d54QpoQodO0BUKLP4OIipQ4ds1xvEkjIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThHnkhQU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEA7606A31A;
	Fri, 11 Dec 2026 19:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThHnkhQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8061F01562;
	Fri, 11 Dec 2026 19:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015776;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ThHnkhQU0yBrVX3m9Jb+id+kMj85NCFPCyVIx9dbdC5GFiFNjHOBlnvq7L2UT86AF
	 dynrCUf62Lcg8UhUhbdY6r3xPazIFAsRrY2ZimsZrC4QEiPC8/sjH/oWizc7Hdvhbi
	 MAYqcUhDmhTo/Kd7giOOjkciibZXpWPl42zg5/dtxCg5Vvx4QY2LCo0Wy1ZFTuE0+2
	 0foAlXNFfGWmkPZbIZkLurFjDUL05nKToX4s2+6ZZHzZEWu9Tgut6ccUc3tR5ruL6U
	 RX7U2Oyf02P9FX/AVVXytPWLgyV08Y0d2IC1ch7+pO64oMYSsWPeKtu1MQh6UDSj/s
	 PR64ZX6YZblgA==
From: netdev-bot+sinfo@kernel.org
To: Ruibo Lu <dingiso.kernel@gmail.com>
Cc: Nikolay Aleksandrov <razor@blackwall.org>,
 Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org
Subject: Re: [PATCH net-next v2] net: bridge: hand the untagged skb back from
 br_allowed_ingress()
Date: Fri, 11 Dec 2026 19:02:55 +0000
Message-ID: <179701577504.3307.10067157642539132864@kernel.org>
In-Reply-To: <20261211185948.931503-1-dingiso.kernel@gmail.com>
References: <20261211185948.931503-1-dingiso.kernel@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
