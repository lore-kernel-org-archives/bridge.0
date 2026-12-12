Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100652;
	b=mtujYvYLUvEAlTy5RMtZRmcAA691yuBj+xIkmfGmy4Yg6rZYXzxcJuHTFySC5n44dZ4C
	 XWFnpvqI7BM3mqeWP78CncCiyffPBJFN9cUP3FnImgb6OTIFJBOAHx0sr0jzucwQygum1
	 Z3cEoPUvUlJl45rur8T8bC2emf8GwwyJyB34mqezq2tQu64LutWll34bbpevJ2xhvPh1T
	 ig5V484b5CULwyDWuqR59f1mPN//QkhEhOnpdlluAN0JYDirrR4nOncHizrUslS0qAhYJ
	 lr3wQ74+TAp8w2bgTTHpgXUjzsJ8et7GPm+FH0BR+tCanyIA8Um8wIAY8wKu6nsWzYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100652;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=j/I9b5d1ixBMhoWzjaxhJRkdVrtvUGB3qVHjSRH9AYY=;
	b=Kw5bWLNOl+0zc6yAXgELU1TI/hw0PD7KABxlzosSREQGMd3XtQzEgXzeePhSooDzUlGR
	 DzSFgths7XdjTczsv489EuPa+A1Bt9M2tWFkbYOAc1ykrOPKasPMtQKeKk2t+XBVCxMjB
	 N2KGNpjGT0RxAA+mApwj0fZwd96kOz6AkXqX4ccaveWg5n4iRD9LyLVc5p0Ya+RUzusSx
	 KuBgsaaNePzRbzD1Txb5Gtstg8JhW0aUWPWrctu52puHcH0zW6B2y8e5jFuYa2xTIhmui
	 ryscmmKDeJk+0b63CO7HPpd06OX6ayDEcKMpr4x4XrvT0SAkLy9+ddN+BmCacPELKSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXHH+q4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64455606A31A;
	Sat, 12 Dec 2026 18:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXHH+q4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E19A1F00936;
	Sat, 12 Dec 2026 18:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100651;
	bh=j/I9b5d1ixBMhoWzjaxhJRkdVrtvUGB3qVHjSRH9AYY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hXHH+q4Ya9m1oYcD8USOR/5Ji2Fi9YoLcBd/ninPfwN71JHeVQCx1I+ZY8Rz8v+Fu
	 0xSkk5Z9yv4TkxBzvQWvSJd+F4WmbCX+Ue0I5NUWIOV8aX9ztb6NXSW6sQOq9eyRpb
	 Ws2p4OJ+AXduinJ60JJtjwueH7bgybXi8aHfHlPgZexZaWmL46VHdg46yafNVY4Eeo
	 3dNKI6yckPiNTtOXoQq7OZWuBh3AztyEzbNxX4KcVoBbxZFLX5pjfa4SIWA9SSHRLT
	 H6lyRHuGQq/qSBhr768+hTk8ovUgQCy/hzmp1b32PkYGfl/rBPbi9R4kAZT0rxmQ8C
	 HQAqmo5YdqmKA==
Message-ID: <583cf88f-f1fb-4516-b5f5-0b150d325011@kernel.org>
Date: Sat, 12 Dec 2026 11:37:30 -0700
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iproute2-next v3 0/2] bridge: fdb: do not truncate the
 brport ifindex on flush
Content-Language: en-US
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Ido Schimmel <idosch@nvidia.com>, Nikolay Aleksandrov <razor@blackwall.org>,
 bridge@lists.linux.dev
References: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 6:42 PM, Dave Seddon wrote:
> bridge fdb flush keeps the brport ifindex in a short, so on a host
> with an ifindex above 32767 it can flush every port or the wrong port.
> Patch 2 fixes that.
> 
> v2 also refused an ifindex above INT_MAX in fdb_flush(). Stephen
> suggested checking that where the "ifN" name is parsed, which is
> patch 1. It also stops names like "if5x" being taken as interface 5.
> 
> v3: move the range check into ll_idx_a2n() (Stephen); new patch 1.
> v2: keep the declarations in reverse xmas tree order (Nikolay).
> 
> Dave Seddon (2):
>   ll_map: parse "ifN" interface indices strictly
>   bridge: fdb: do not truncate the brport ifindex on flush
> 
>  bridge/fdb.c |  5 +++--
>  lib/ll_map.c | 14 +++++++++++---
>  2 files changed, 14 insertions(+), 5 deletions(-)
> 

applied to iproute2-next
