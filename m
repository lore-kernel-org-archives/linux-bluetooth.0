Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533182;
	b=PvlwH+Lk9ejbr6EVIPoDXc/Bi0pzeOrIq7FsK9qhWttFZPJoIeugnvyFPvvg1Wy711uL
	 BW9OfWm9klkhPPKWSRY/XWpe7m12EBHSCYzUZkqUHST6b8Jg/Xc/T8AK6X2ZVt8kJUs7d
	 XxTU3B0r3oEpxc5jlnsDVzlHWFpMnpS2o5lrt8+oXr3s1E47O6G9+aq0koseTHoFAIY4K
	 osisSpyeUL+2fql/AOywp/exvF+SQ9VBPccxEpixJTna2fKmJ/FC7iQSSg116pUPLhD+c
	 LWKej6+niIRtpKiOy5b3dyW9Whdd6zBFyY6Mj5AfJ654RJ1jl46k/8ewZ4NZLdVfZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533182;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
	b=MsDvGGLNt4j6ZL6hXoxpbGiaGadfpcjhUX8lOjbbwSyYMegXKOk9AznCrdf8K3qREPvi
	 HKrgIsiVC9WHw07SGZSGnP5xPxVCa8vlO5O4hkPHW8GrmdYl/ALexu/U7sFNvF5vyjl08
	 wcmAJ6vC2RWO/rRVd9W18kauZzixO5mHtkxX5+ztjDo1aIfIWhlRsksfqUv5/OFw+Q+U5
	 ssRxFSnaurF6YqR7bOoTH7hcQLHD63r5QXrMlq47lmknyf9n9v1h5YUXbgSc/0hLPO22v
	 w+9xPUTVzmCgCtlvO855nVRMYx0NoywXDsVNNgui00CbCPhDBHaFb6zOWGnZ2YntGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SI2C3lXm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qike5uZ9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDC2606A687
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDC2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SI2C3lXm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qike5uZ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797533181;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
	b=SI2C3lXmK5XZbZIzQmg123ZEMAcE9jFD3Nu10wv2c0fLkzeTRvmZN1KmonjdOfm/0YZxwx
	CpdiTqNgBauYZu+OlUMxcQiEAC2r4EZZyWT6p+Idl68OiTGTq76xCRl7Wc8L4G5s8uspwW
	1mbXKPz6Ft4kbl0ofJIv0HjGBkv1bNs=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-620-abcFlObpM9auBnSrUMM3Bw-1; Thu, 17 Dec 2026 18:46:18 +0000
X-MC-Unique: abcFlObpM9auBnSrUMM3Bw-1
X-Mimecast-MFC-AGG-ID: abcFlObpM9auBnSrUMM3Bw_1797533177
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4eb08a80586so814983f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797533177; x=1798137977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
        b=qike5uZ9VUb1u8sXtDYo9jxP1vjqDyBoqjKKXZ1aj3/0Y2f/FMqjQg74YNw28/6O1y
         mVLzfBR6hsXPbF3pSjtAeGkrwvbAIkNPnB78f31muYb/sla+WzM2bQ8236sWD+zWUfxK
         /89QOPZbe40jXrwvy4VNx5J5ya3I0TzfrvulAGeR+ouWdrtEBXogI7xzSor56eQWDnrK
         fvaSzvrKx2U579eu2qL1a/lZuoEF2TPpltc2D/EdSzJzy6q+C2AjbtA4IhtgLinhh5tA
         OAt76uovJagizgpJibsUkIql4m3eCnhgIT/nMtXgQLrSrh7GwoC04faaBYejuAVjtS1n
         1Pog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533177; x=1798137977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
        b=Cj6pkTT7Fk2hFxy25OpQPUBLH9adziGD/lp80BFBEQywOhCVKTOGQqwfJE8Squazwt
         SNxhs638D9LXypC7D+jh8o1vM++t58R28YImpgrn/Xdn9hU+0ZMTs+BybOI4FR+NCtBL
         ZI9FNACIw4uyFfwbTZwrm70eOJh5J0Bjh6jDgJuRXYI+DJq0HKgYghswxlK8KcYGVwZ0
         VkEueTOTt1nEAmUUXdtBj+RC1NCIqF2s6WvIqApJ8uN92ukTvbSvygdfL4cKga3ZKJkc
         HIQfbzTlPSZ1fH7AR7LGI9J/dMg4pIEOwKSfx20B9subA6tqtMXc148SFXhWa36qCusx
         iOlA==
X-Forwarded-Encrypted: i=1; AL+hErHNeyt1H8gsX5nQryBZL1tOa3j/ttN8D2aUgJhDg2ghAEwkhrxJLFg48Igt+hSNhkZ2sF3wHX+34YU8M/Cf8Tk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE12cZjhbcU2tAlnR+YrXEWz0/uu2yVycgPCgfc3h+MUhXaruWL
	+W7V+nOP/ephkJS/gNJTaxWt+tm0hJg1b1T0MFtbWMBTFrbDfPAHSTqV+VtOR1qRPFWXFDqU9c2
	RCWZiUjZyQfwjfFlKnO9WbPaUExme/J4MgQ50vjVrzCwYtss2POPfu0HsLFrTpRzHTsaJCg==
X-Gm-Gg: AZFdTZc+vcID0LcimEgxG5ft8iDaPZZnZIRHQUdh1M3NR+ZYn+8prLTKf+dXUS062PA
	0cEjCgmF5BD/vgDzBM8AG4wUZbpT5NXNOvG2ltmxt3Q7gEsQTRggKO2A7LsSbyTn4/KfUdf4ePG
	x86LB1FI3ObVhub/WMVKQHdeiQykPWMChXHYungKsvDTCaZkCk9U4s1dmYq7TumlwSKLw61AyiS
	D65JpkTVzvO802vf+wVyYItFfdh4dDzKRWj+rwSm9C+uwCBo9Ucdi0JwBtBIEmlbx+f5SM3Hgn7
	UFAnQsaKseGUMi05+zOKjUYgMD5SfJQNit1D7z6Lxu8vV5SSD/0qTZ7nP5phdahhxtbZxT5mYfq
	B/NdxLkiouCtyxGzrN14eM0qrlp8qvjN5BrMETXSKqt+YGk4AYURsWqhjTnNte1HAv9MaogAtn3
	NjWaGFb/RAUKlkEC/3Jf4ZFdAGFZlseGykoTTGQmcg+2ajjbior9MU5jI=
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2014 with SMTP id ffacd0b85a97d-4ec55622151mr3914395f8f.3.1797533177304;
        Thu, 17 Dec 2026 10:46:17 -0800 (PST)
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2014 with SMTP id ffacd0b85a97d-4ec55622151mr3914333f8f.3.1797533176823;
        Thu, 17 Dec 2026 10:46:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm15274239f8f.7.2026.12.17.10.46.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:46:16 -0800 (PST)
Message-ID: <eea30cff-6992-487a-95fa-3f6911195f45@redhat.com>
Date: Thu, 17 Dec 2026 19:46:15 +0100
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
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
 regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
 Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
 <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Thu, Dec 17, 2026 at 1:37 PM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> Hi Luiz,
>>
>> On 12/16/26 03:31, Zijun Hu wrote:
>>> Broken HFP over HCI data path is also reported for the Intel btusb
>>> controller 8087:0a2a
>>>
>>> Core spec requires [Input|Output]_Transport_Unit_Size of
>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
>>>
>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
>>> controller.
>>>
>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
>>> Cc: stable@vger.kernel.org
>>> Cc: regressions@lists.linux.dev
>>> Cc: Kiran K <kiran.k@intel.com>
>>> Reported-by: Adam Reeve <adreeve@gmail.com>
>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
>> This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
>> right now, do you have any objections if we pick the fix directly in the net tree,
>> with your ack?
> 
> Ack, please go ahead and pick this one. I assume the one from the
> Fixes tag has also been merged for 7.4, right?
Yes, we have 3efdadae3a252b14ca1f62b16e31a9aa7c5d30cf in 7.4-rc3

I'll apply the fix, thanks!

/P
