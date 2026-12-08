Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718799;
	b=QBUckYi5Hi37Gy9SEgoM1CRknju7aruHUpPKlh2mS0xYTAcXw/dgHu++wetkGXbnA/c9
	 cREnG3G0Q0RfgtT/F7lN4o8GoIISHf+p5tikWjZ/Iga0SNIzR5boGJ+oGcDrXet9ID52K
	 13x3hL4lW1GlxnBj43cjN6w2dEkeE/Z6Vikh+KM4CjiRys7OKA4FFI2LgmV3wOQc1MLDC
	 aEdajWnRsrLPrQcA4j5In9xKpk98FKWDxoCLl7s3TCq6EMGK4hrwWEV51a8CgUVs6dM1m
	 0yURx11Z4Aijj3NFOTvIr+sII/oSdoUbeYLhXEOofQo+mD3ff/8PbavRuwQT/dp3TWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718799;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/WIV67qVKV3uwexlrJZ+uV1/8w8Lcc2mugk6ntJ/gYk=;
	b=JO/Nj5aPhZ4Q9i8bjkiqaRdV8y+M6kIGzZHnTasAJjMQDonEIxJjuN8KvEVB1CEscWBe
	 vndXvNH9HmFjft3fXXZOmjOU4dV5yF9pgbnG5IwqrzfNY39U3xVoAtsCKlhklZQMVpkJG
	 rjOIYFUvsTuohYUBFoc0XOCbvXW372C0nZvoQx7GyMJbXQznEub86qREzCx8EGhZfxnzN
	 WHeSMHF9Q9AllXLn3QgJ7rdL0fVPX0Lihnqbftn9xEAP8CQM0A7xZ+FJOCX7z1VGSL1eP
	 XEf3CIYux8L0fB4Po0UT0t7e6bRp9/S0iRtNP9QmbFCUussEOVloi8myOxTz9D8ib/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="eVJ+GC4/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nhMXPXPT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3317606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 08:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3317606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eVJ+GC4/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nhMXPXPT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796718797;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/WIV67qVKV3uwexlrJZ+uV1/8w8Lcc2mugk6ntJ/gYk=;
	b=eVJ+GC4/N0+vQoWD9OU+/Xol1Q7+65Bhxc1j9hUpmpConQvuTVFKdcBGUVlyPC4TNdlbn3
	TBz/tc4nVsPAV2lzxCQ/oA0V/vMF4shUxo8rF9tSZLEjkTIxVBb+kDEFB66wkOO7nap9uI
	nQPLOvRpnKSvhEGfGhC17n73As7OoXI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-422-pETv_gjyP5mV-sqSmOx3og-1; Tue, 8 Dec 2026 08:33:15 +0000
X-MC-Unique: pETv_gjyP5mV-sqSmOx3og-1
X-Mimecast-MFC-AGG-ID: pETv_gjyP5mV-sqSmOx3og_1796718795
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so2933209f8f.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 00:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796718794; x=1797323594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WIV67qVKV3uwexlrJZ+uV1/8w8Lcc2mugk6ntJ/gYk=;
        b=nhMXPXPTXlnzDY+piDW9zWv4A8Z9gRqKwDPCY1NUMGqkekie/Q0sa07HNBEhc9HWLC
         BC33fSK+0w74R9nIwoiYwpdWMGnixxiThQgKDVRz5LZiU21bNaEqPQGEwN0ZBXz7DCj3
         Zze6bJRql1ZoZkDw0dy+luACK63UQ+b/5WpiLuwTmK491QK7AfKF+7zarBduIhfHzv/O
         KBNmzwFxiqSOEB6DAgZ7XT2pXhrTJH+gKchGQs9/S6gAowdMhqPGXk65I9ZlXNDBJm3T
         w4z0U4c61KZkD8fY6MkgWhY8IF484ynF3chPcsvsHhPSkZYdjAveIyoB0bJzy6y9a/c9
         XolQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718794; x=1797323594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WIV67qVKV3uwexlrJZ+uV1/8w8Lcc2mugk6ntJ/gYk=;
        b=H+2Kd+BKZLALPDtOQNiWSd1RT96SKC4VzmJTJqXzkfxGOM9HRr0Yu1+dlDYamHBrbl
         nRC4ka1cKo7Aoh3Ky0Cg57OqyKfTOsFYqhgMsJZcP3QXQTTarGOeFgkSPdF4EXD0XRXk
         bxLzhvvwAW4QXJ8iavIZE0weBxdWx4jrqOfLWOLNZK2oLNuy0YJec77Wg32FlgpHTVFd
         +abSwmUWc6ep62jxBMqkruhfX09EmxhaWCGHCdgHkMgbGlMVjTLCa/IjN3TRxa7r6Zjn
         19u7Kka8shPEbdb1LzAT0jYecSG0nIuJFHbbAsO1oy0TP4WOOQjkY8q/c7U9FIqvjZ62
         C+/A==
X-Gm-Message-State: AB4q+uGi8ozriDFLD1wlmhx3GSgeANJAptw6eFM5q0iC4In+8GhGiM4z
	65/MY60Y8Y617LDrcvHUIZ7luVl5bMJ867MZKC6nWtmalfIg8GI3ZVTxumjtB71qJo07hEDjIDa
	7eHy/eJzsukwwLYsmnNE8l7OSVuzFuZD64FtgcHg2697RnIUFmFqYz+8ObyXAecsUD3JrLA==
X-Gm-Gg: AZFdTZdfui2tbp1SZNXmf96FZ6kIO2OvNAZ0b+DQtkeEi7lSZR9Dz/gd5Fau3anAP76
	z3Y7YDGy49FcSJBU6KzWk9UvycCMGDRWPAhJy5PAdcmWhdDEa12FBVFHlrD844eCsBxihaWBPeh
	s9yY9fq92wpHMO17qD7ch9TfK717hZGvTKVGxo/qjomOQyX3/dgrcqZ7jlpj+B9UcrXZeOqx4MP
	/zJmRY0DZypxtFkNupBbhjBdY65JJ+BWzcgYnkie0WVE6RSpUya3bq/QPHztUAXjI4UhLy1+xKb
	hmq7VHVh3vL1c3pfuiJ5Gi/ZLsNSANK8qjfwQsg7RaZ1yUU6KoJngMTFVw667AROu+gqOU9rKNb
	dBwcWfBJ4ObOMqVk1WuIjvZIORF99Hk/tlTIHHI9O0wJ8ii34nIqU9suC1SvBaHYc//PjP9sUpl
	CwJNm3Y45V324iOd6p5aHRrOCyjZKh9SN+6VXhTX39B1A=
X-Received: by 2002:a05:6000:2c09:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4d1e8cc360dmr27142203f8f.18.1796718794495;
        Tue, 08 Dec 2026 00:33:14 -0800 (PST)
X-Received: by 2002:a05:6000:2c09:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4d1e8cc360dmr27142155f8f.18.1796718794049;
        Tue, 08 Dec 2026 00:33:14 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm6506328f8f.42.2026.12.08.00.33.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:33:13 -0800 (PST)
Message-ID: <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
Date: Tue, 8 Dec 2026 09:33:12 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] bluetooth 2026-12-07
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, davem@davemloft.net,
 kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org, netdev@vger.kernel.org
References: <20261207195347.2245531-1-luiz.dentz@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261207195347.2245531-1-luiz.dentz@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 20:53, Luiz Augusto von Dentz wrote:
> The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d960a96:
> 
>    Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access() (2026-11-20 10:57:23 -0500)

It looks like there is something off? I already pulled 2026-11-30:

https://lore.kernel.org/netdev/179616300850.1032040.11187506973336952408.git-patchwork-notify@kernel.org/

but it's included here. I guess git pull will handle that just fine,
but sounds a bit strange?

Also this is quite large for rc7, is there anything that could be
postponed to net-next? i.e. lowpan issues present from day 1 and
triggered at device removal time could be candidates for that.

Finally 'Assisted-by' tags are not required anymore and should be
actually be stripped. Definitely not a blocker, to be considered
only if this is going to be slimmed down.

Thanks,

Paolo
