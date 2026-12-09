Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810630;
	b=5c00e2BkqTQF9BlhGgJbEAdo7fotH8/yFGfu8/CUPZH/iTwuVrCznp6SsYpDyse9IF52
	 XPEsxmt87xyWedzRisseUKcU3aq63gOcJLAtxPQPCgW7SmdiGhbl6LvrjWjhJyhEDioH4
	 heNJIjStZfwrm2Hm0F+7iHQFgK+o0zjW8feUXRkATGFhUSYuvKTUwz7oYGP2dJ3LDpW+b
	 NGem6/8ccoBXfMP1c1kRxhzSOYD+NDj5Hd2FC0aJXbocLmoMMfPK6TB+9Y6UsDxQ9W3F7
	 NZrKGCzKnrR45Nd2JAqyjgMh7461Wboud2GTAPLNWIr/w8/imiBcx7mqSlQi8eatFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8JVJLjSE4I27yD2oZS4cpAoD41syjg6M02OsQAqAG/w=;
	b=R2hyeZ8lJAS3GehkNbNl0DixTXZL55smiyq/Dgbph+1YRyhQXv4Pg3/uxCLV2eKS37Nb
	 Xkf6SET6rbevNoy6lplUl/qj2xMCL10wJxjmb6+4t3P3GgoQLni8SdLnpMU7VeftKjzO3
	 oqHnCiJI3K+2MHnTzXz0LrBg1E7Wvv5OZ6pNZq6h0pHTqfuadzRDTSefNw0Zi6N4q2w0l
	 s0JvlfteWs3RecLSNYxMUa9UeNClpiBUkrBz1gImBvTqo6ZQPSy5nDT+kZZ6TziQBp2eu
	 G1wcaQ3WA3Vljl0VXICQejz227m72nzq5ISP6hNh5MuGExC9rjoPHHczA5plgJciRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bCCUGeww;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278A7606A31D
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 10:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bCCUGeww
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a9be758734so608056f8f.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 02:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796810628; x=1797415428; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8JVJLjSE4I27yD2oZS4cpAoD41syjg6M02OsQAqAG/w=;
        b=bCCUGewwNIUZFUZ035weISIP9fjPryr99UMMdalqF9aiwVuzKYR5cTqtiqzWyVTUoL
         qOzQ+8Z/JVdi75EA7Ow+c3+2u8Rk0zGIyhXuExhyImHOiFbJAeTWQ80rGV0jQCn0xSKr
         kfarg2Nh5lXwLGqYuZLlDzIAaNKYqs43IUWKvZRmOnL2IkN7YNPueZYRF2FYCnYuVq5Y
         uxQO2olAPIQn6P5m82Pn6P29J0+CQqQc4XqY/R8RiMDxULfe/sPdysRxcnwYs3ybztfq
         WyGySKT/sZo3FdpNdNETQytw5idJB5hpr38VkG7K7btn0/UKTJDyxCcDfWszzroahRG4
         7Syw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810628; x=1797415428;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JVJLjSE4I27yD2oZS4cpAoD41syjg6M02OsQAqAG/w=;
        b=cUVGToQ/LgI1Ifok3ZZ/3iFdAo9WbUryd5JnkydtdorMh33BgoD0UP+Ey1Zmb7nRb+
         gXU7uUhNcWdc9cKp7jF7j81qgSDQJ9AXckHJ4kEhDsQ2dFrSPK45oTa95pbxz1rdlT1B
         A1V/KbXjBE4IZhcQH2ts7kX6H6+Vc0lNi8aD0CS+xHSZJRi2rs9bl37kECgeSKs3f+KS
         3/d0y5sro8WPmDAnHShhPQs+QyZZzpfKAcxGY/E+pq2NwgMZQBmmb2luL9Yo3+6hsd/v
         3JlfpxUJk4Zy7c7InqzeHvCtMI47W5CpGI6VNboYVrrFl4KVyVfoA6BDA56tFwfJoWaR
         FygA==
X-Forwarded-Encrypted: i=1; AL+hErGTi8LlW+e7brfmGYQ4bTZNLor0VrgsCd+Cm+geE078f53Y21I+zWV+nOJLEUvW26MAi26bZ9w=@lists.linux.dev
X-Gm-Message-State: AB4q+uErptnN6CnvzAJh8vCe25EVoXz+ykFA7TVDV06dw9t+PypQ4PZP
	jc6AxhQY9kqD/VV3thXp+qi38JjXOTsz8iBTNME2ZBuT+AxGJdFkDeU0L3HGCVPGg7M=
X-Gm-Gg: AZFdTZegxlVbwwPf6ueQzyXRlF5YmIVEKNfNQgwCcTu31n90ccdEuEDcDUzA6S88HnY
	nCrWpVZ6RSw+Peq6NvK7t399farORHTSjv2z8XpEF67OzaAquAi6qYSrTvkS30dz2ncREbIL226
	tvjc7bDepN4EgMbEqBzfez8fLMTlZhK/rTxTMA4iJYHVo5V4uTnwjrAVioXeIUcC5fIlhtN83x/
	FaJxhUpO0VbEQSbi0yJkbCqjfBtFpoYVtQ7P7GlFccV6At5/iXLc0Erp90N7LAOYGLvpYyplA8z
	dOjcMXiZpfpiBoUlRHTWzBKHPF39VoEu4RCJHkiJc4embL0S31lb+GTrD4Uvc2t0hPRJK/bW+4N
	IYE24j4v1uEn9p/CdmYTx0yb+0CXIZiIyY+doYDC4IXtzB+RmLzukd0CRK3kbjct1X2otLg0x0A
	/BgO/esJd3K6fffPWD6y7B3MRcnclwd4mW2VMDAjjKiMFpvN5lNscLsQEE+PQyN5fhoAOPyJ9Ks
	WoQ3unj81evEStRbEL9KynWgMRzJohFIPHbXxsS8V//j2tk159/oI7OTm7HkjGp7JyOAq9i7bzA
	MOPA1Z6HGUrr8HEqfr5AuvtqTkQmKLqCVZuwC58YCfGbQcia6NnjqKNYSQ==
X-Received: by 2002:a05:6000:238a:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4e040bf7578mr4213427f8f.6.1796810628071;
        Wed, 09 Dec 2026 02:03:48 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81370sm5517292f8f.51.2026.12.09.02.03.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:03:47 -0800 (PST)
Message-ID: <31c368b5-4f48-4a6f-9bc7-91ef78d5f444@blackwall.org>
Date: Wed, 9 Dec 2026 12:03:46 +0200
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
Subject: Re: [PATCH iproute2-next] bridge: fdb: do not truncate the brport
 ifindex on flush
Content-Language: en-US, bg
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Ido Schimmel <idosch@nvidia.com>, bridge@lists.linux.dev
References: <20261209010023.629652-1-dave.seddon.ca@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261209010023.629652-1-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 03:00, Dave Seddon wrote:
> bridge fdb flush keeps the brport ifindex in a short, so an ifindex
> above 32767 is not sent correctly. The kernel hands out ifindexes in
> increasing order, so a host that creates many interfaces gets there.
> With 32768
> 
>    # ip link add br0 type bridge
>    # ip link add pa index 32768 master br0 type dummy
>    # ip link add pb index 100 master br0 type dummy
>    # bridge fdb add 02:00:00:00:00:0b dev pb master static
>    # bridge fdb flush dev br0 brport pa static
> 
> leaves the port out of the request and flushes every port, including
> pb; with 65636 it flushes pb instead of pa.
> 
> Keep the ifindex unsigned, as ll_name_to_index() returns it, and send
> it whenever brport is given. Reject a value above INT_MAX, which only
> an "ifN" name can produce.
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> Tested in a new netns per row, with one static entry on each of pa and
> pb, then "bridge fdb flush dev br0 brport pa static". Entries left:
> 
>    ifindex of pa   before          after
>    32767           pb              pb
>    32768           none            pb
>    65536           pa pb (error)   pb
>    65636           pa              pb
>    2147483647      none            pb
> 
> "brport if4294967295" flushed every port before and is refused now.
> 
>   bridge/fdb.c | 7 ++++---
>   1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/bridge/fdb.c b/bridge/fdb.c
> index 05f093b5..70fc9a57 100644
> --- a/bridge/fdb.c
> +++ b/bridge/fdb.c
> @@ -758,7 +758,8 @@ static int fdb_flush(int argc, char **argv)
>   	};
>   	unsigned short ndm_state_mask = 0;
>   	unsigned short ndm_flags_mask = 0;
> -	short vid = -1, brport_ifidx = -1;
> +	unsigned int brport_ifidx = 0;
> +	short vid = -1;

you should keep the reverse xmas tree ordering

>   	char *d = NULL, *brport = NULL;
>   	unsigned short ndm_flags = 0;
>   	unsigned short ndm_state = 0;
> @@ -894,7 +895,7 @@ static int fdb_flush(int argc, char **argv)
>   
>   	if (brport) {
>   		brport_ifidx = ll_name_to_index(brport);
> -		if (brport_ifidx == 0) {
> +		if (brport_ifidx == 0 || brport_ifidx > INT_MAX) {
>   			fprintf(stderr, "Cannot find bridge port device \"%s\"\n",
>   				brport);
>   			return -1;
> @@ -912,7 +913,7 @@ static int fdb_flush(int argc, char **argv)
>   
>   	req.ndm.ndm_flags = ndm_flags;
>   	req.ndm.ndm_state = ndm_state;
> -	if (brport_ifidx > -1)
> +	if (brport)
>   		addattr32(&req.n, sizeof(req), NDA_IFINDEX, brport_ifidx);
>   	if (vid > -1)
>   		addattr16(&req.n, sizeof(req), NDA_VLAN, vid);

