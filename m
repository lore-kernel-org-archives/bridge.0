Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814884;
	b=ehh74dF7wkvhT0TqMO989rdupTdkjm2WqC/6sMrwQJ7HT78wMJuiRxqZuJVvPsHUxEbM
	 hbbcgBBmPRjXoL3xWHdh/FeqseeUGD0XCcRFfrbK0ei3Gd8YUvLZM99i7GPzJySzpGsNS
	 KfkEeN0ea65ycrFjdJmrU/kVUVQlpMva5XglHoZ/nKEk2pRoQpYWrgOKKplNglwjylROX
	 a6U2rBhuTUhs3/aSrLq2SofeixNrTFNLfsl+QrhisKaDEZq1KVt9HIyVp/TxfaTfqWOGB
	 vPm5mnJucECAsfgPhbIZxTOZWD8RrK/J5DCrG9c6MzsKKTTiVhZO3PzIB3PaeQCXbKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814884;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=G8T5akmSnTxYkXjHZg9yHRl0evIMJv/mLpBDuKw42Fo=;
	b=nVm3zbdoHHVSVPQqgWKddholwh/P+WmHBBHrNi+Efanz8TmGeiTOhV+2dnAjHZYQRbfC
	 HX53vdWqRBE5J+i1TYFyJCLQwj5W9eLpJRyI69w21dnViG5tfe6PA0gQyHTFjntcUEFec
	 xcQaejedXdNR43tWwLU9w8yqZJ4ypSa5693iHYIW7Svp+Jk+V+r8Yq+3WL54Drn1iqE/p
	 FZZAmHK6p8VddHucoS1XM6ilF829574ROJ3MsxOc1phs874HH1V2K8fr/BAq2v5hBjqrA
	 oIpaUO7pxJiGYfyuNg8y2ZlG4ddikWTFXzvG9htBId0V/mW2DLnNfkGC65JCHo9tKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFy8rcgt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE3E606A31D
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 11:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFy8rcgt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G8T5akmSnTxYkXjHZg9yHRl0evIMJv/mLpBDuKw42Fo=;
	b=OFy8rcgtHP5/1CrLgkI7nuMYxg8bY2CfN9D7hiZHk/VpClqk5FolR3sXje8V85hPtPVFC5
	Sztnh31mW1HRxTFYUT209XGx49XQ/pTRW4JoiENneJU2n2QlbiikEpGuA1tvbt3Y5UltFJ
	EX/ubSmOMHXEXabFCUth/eAp3MC4YNw=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-313-8pM3_76jMKuYxlKNC7_V4g-1; Wed, 9 Dec 2026 11:14:41 +0000
X-MC-Unique: 8pM3_76jMKuYxlKNC7_V4g-1
X-Mimecast-MFC-AGG-ID: 8pM3_76jMKuYxlKNC7_V4g_1796814880
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4deca7972c7so683581f8f.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 03:14:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814880; x=1797419680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8T5akmSnTxYkXjHZg9yHRl0evIMJv/mLpBDuKw42Fo=;
        b=Jxpi9fpcbh6Jfuc4T0DOskzEv4yXiDkT/+2KCUf16V/frcljm64W4VEtbxNCkY0kMK
         sJ7TzaZaPMERELyxL2Fuf86e2okHzhQQhYbwnGJ6WVMHK4bzWBTv5YPPgywMftvVKj6B
         yxlY3MxdwJ2u+zOGT2Jj3JVrz0NXsOS7GuBeRjTpU2WQYA93Ruu2HJoPndi1yd/8r8XR
         ivoB+c/DgfCQ1kFPj3uetUYqRlD7Azuu553f3uWeLPvfnb5kqdsgXMCDUYz5iwUI9W1v
         +QPsF/41PwRbW3x7DGP4Qr/7UfXjKGsI6x9c2j62yQ2N1gPaQamwNrdzphDuzioY5Hwe
         rzFw==
X-Forwarded-Encrypted: i=1; AL+hErFA2bWPa/zHmxWc07M1rn9UYrVkjDGJAPlH0WHZhECxKi/jIhaPhONd3PNy6GyKKh0O9V5ueXQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uF7hMCo5kuxr8YmY0pzvp0PwQINLGs1JmQnv/zaAzh0judk7EW9
	2+kdV4UHMorYQnvqFPaNwp0AkWmxXURcPyMz3kUQtL16X1ePAuqJtj5a/+gjVpXg7JQPYl/O407
	2ZiinLcujC2KahOoXDZ1ORdcgHq5Kd0JFB3EoXp2nQApT+byHMqm2JgI87g==
X-Gm-Gg: AZFdTZfk7BMStdb2rR9HFeBth8wbPPkJlJsObU22f2xBrOWPo00XV6XmTo++Jli+2c8
	x/rVEAX9uDhDOF66h3seEXva6Z3RwSmAtkWM30VAE5sDr7reiLcKoG4Ti48UlNHwFR0K9QcL35U
	zVQaJvyDgFc2y3gNciXW43LuGvnhzbCRDMlPZpWiJg3SVegU61BGkss+ESLaVynV+EgJ/nLCR61
	iqKyqrxQ5zbRgSAPGiPy6lCfslKudg0NDi/CC6LK3iWSmFQ1JOu/KK2tPj8H84CQLwkzzZdw0kt
	ARK24WVDFPTGPdApMIprZgwTfCDXTkJjc3cmdsuqAO0dfS+3UzitPsHQtJsxpeSBpWqo+A3V3U5
	AJs06+fhF2E8XLIhMpiMW+UPvIfytQADbE3Zc4iBU8xAC9OVPTMFCG/2OEulAY4IjHsirXkWzQw
	4rxfCdocQStha7R9uihHk6MyrfouC+ydMrAyfW0p8R1VU=
X-Received: by 2002:a05:6000:3106:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4e0427bd9b9mr3809535f8f.7.1796814880343;
        Wed, 09 Dec 2026 03:14:40 -0800 (PST)
X-Received: by 2002:a05:6000:3106:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4e0427bd9b9mr3809474f8f.7.1796814879861;
        Wed, 09 Dec 2026 03:14:39 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm5453175f8f.34.2026.12.09.03.14.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:14:39 -0800 (PST)
Message-ID: <93ed92ea-e840-45fd-9006-5d71c4c70e1d@redhat.com>
Date: Wed, 9 Dec 2026 12:14:37 +0100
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
Subject: Re: [PATCH net-next v2 5/7] net: dsa: microchip: ksz9477: do not
 learn addresses on the CPU port
To: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de
Cc: woojung.huh@microchip.com, UNGLinuxDriver@microchip.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, willemb@google.com, daniel@makrotopia.org,
 horms@kernel.org, f.fainelli@gmail.com, razor@blackwall.org,
 idosch@nvidia.com, netdev@vger.kernel.org, bridge@lists.linux.dev,
 kernel@pengutronix.de
References: <20261201-ksz-stp-link-local-v2-5-5dd1201d67c6@pengutronix.de>
 <179638565405.3146.5813472222670938710@kernel.org>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179638565405.3146.5813472222670938710@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XBgMnqaHMZbcBaVvCJ_kuLfr5dQhJEvNS7y_cJxjsL4_1796814880
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 13:00, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] This patch adds a new refusal path to ksz9477_hsr_join()
>    (drivers/net/dsa/microchip/ksz9477.c:1959-1965).
The above looks like material for a follow-up to me, not blocking
this series.

@Oleksij: please note that you are expected to handle/reply to
sashiko nipa comments.

/P
