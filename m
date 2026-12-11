Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004139;
	b=gblbLH47/5guzT9OVEFjozuW1iAFFGpCZTgQhBrnJ7DdZeM4V/a8i1MtStV5J5ADx+4p
	 h3ej3/3+SVVOT45V0v7xcQyKy+YY0DLmZvCc8sJv8jkwC6q9vTUozoPrAai1mGC/w+k4Q
	 pTxDWR1K4Mxktf+yBPYn7dP7BWWL+Srz6zjiGye3ajlTOq7ONDD7Wi/qk8mOAL0vQAF0x
	 UGWedS7w+8AviyOm+d8W9Je13amNMDeWFwG3lxHjraoBG7FkLWN4wACxDhIl1f/5ZQtle
	 NoaNWy5Xn7L3e4ZwwrEabTJiN9EJfBYca3KCfxqXFh81VJelMhte5XTwyZ9DRWPYF+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004139;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+ZmxmE0vv80xRqm3FZqEft7+Pm57cAg3nqh/euA/ios=;
	b=F8EUnCMn1QPZXECoamNK31EMK5cQg0fWZeuwjhC3moTs3nJIuLUuczJsLFZaT+UahSJe
	 IqbS/5JVzqSUSWhRevX83K/XsLUd+X0nixRAfuop7gqpdbv0iEGiUgp59F4KSnes+veLU
	 QE7F5aJLQVXartTyTC0D/T5xB8/mzzKN/WkZVIkTQLufyr5rdJxrjLvBvz4gFTiI+XCOK
	 pespmOXeX7+YG2nhcDEJ9WHa66+InG2FwNYjE8RlYLKiIv84YqPr0HaUfVwnRa8P9jqbP
	 goZSbOZYKrY+Nap+VMkKNWf3AStv21Cv1ZRKI7vbWUo3HI/U6uQhnnoK5rS9lMLOLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oe9r7yDn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eIvtwPSD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9438F606A32F
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9438F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oe9r7yDn;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eIvtwPSD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797004138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+ZmxmE0vv80xRqm3FZqEft7+Pm57cAg3nqh/euA/ios=;
	b=Oe9r7yDnRx803s8NvrmCWG7ypzNe6mwcB6qgoUxtx+qe2vkGs9yzmDFO7GIQjo/1r60T8+
	aGRDPS9KdJQ1AXVgFIDYQA5bWXU4+v9zvy1JxHwTi67Mc4hmHEfcuFaVlEzENbzDLv/CM6
	Ix5QFRoR4jgTE5+57Fbn/8NWyLPbYj8=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-131-On1M-d9YOwicUnj1Y5kF9A-1; Fri, 11 Dec 2026 15:48:56 +0000
X-MC-Unique: On1M-d9YOwicUnj1Y5kF9A-1
X-Mimecast-MFC-AGG-ID: On1M-d9YOwicUnj1Y5kF9A_1797004135
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so7890175e9.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797004135; x=1797608935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZmxmE0vv80xRqm3FZqEft7+Pm57cAg3nqh/euA/ios=;
        b=eIvtwPSDE6CaqlZUz3tqV5GKaOYFPVi2XEYw597p7yCgU8M63w3eq11cH7opgDlLf0
         XoshmlFVWk4D+mnxzcqXl9PtlS81HEDpuMh2YUeiYvu2FeWxUdMedyYae4RI5/njqZEe
         dr1tScnaqT/s4zBkcjm/oZzktkDTyIRQ2kgJ3WdKNpDyllkYh1vwj8jJTHztkUd1zQXg
         Qf9v9i1YUhn4ZgetBoLBCP04m3uvAVxHLamttZdndZBFXGAwFpyMAn5nsOIfKqTTCQ6U
         jguqiGGu5s0TjuU4XwRg+fiWAene0xxTHLArS8f7vgzzCx/hPdvu3xrnu1S0LXWrrRT1
         HOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004135; x=1797608935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZmxmE0vv80xRqm3FZqEft7+Pm57cAg3nqh/euA/ios=;
        b=F/kwE30sfdSpfwDxheOTFb7rTAEADCcwQgQtTiJeCJMsCxv9IklEkeRi6UGqank/gW
         3JjY1wV8ZEFWYsDkP/8e5XsfBnvFLQkzZQEfjsGTg08MXnD2lBqt6fXmyaJKBFa3lWm5
         oGIgBXM7CRXEkZrFrGMkT3KSArhW4y0m2eVMrmdJpxmYpastgjFbL1H61DEomp6kWGJx
         T4PpyX2O4Pl2TYN7pP83HnFYB8nyVhUXMMLt97qCU99peII2LVs8rUnNeDT5RATdpN2a
         ohURLuBhTcow4hxUaca5Q+02EOtz6F53RaZKoUMMujgqyI2IcbLKsJmElvFyU+oD8q5H
         zE/g==
X-Forwarded-Encrypted: i=1; AL+hErEoa/mKBXw9ibYkVk05TvHxT/gRY04JnqSDYtO6PN1Ro/FW3qU0Vs/8f9IM35J3yAbtlpcB+HNbP/Myw0k8vd0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XpaukVtmHgXwYSzRx36uJnqG4GmBwyuCqx8xtBqK8O7Kh3AUy
	bdLuJ9pxRLyNy+4IzlPz+SVLo/9MuRzCpfAtV9jdsOVb07m+JhjkMVjmIRyYxkTCl4T0byL0CzU
	bFhw4AUZbbB4ql/kCn0Nz26n4UJ/19/IKj7Nmc/nhN+osHh207snxwr6L0J2NMw2KKZEl5w==
X-Gm-Gg: AZFdTZfrJDlfwM+gNt61W+eYQ0wFBJhpjz9ytDh/40e8NCScpPBiFHds/j1En+njUQP
	k2tMRPGgkL4qR6Pfd9N/WHqVJQ/sJfMCwLTMm/ZI+q+8vZiIjhDW+V7AepTAFyPhqDIvfr+RDTD
	M9yTjmwEZxL2R216cziTl7pPDoUIajcR4nQXNGceRE7WuqrbBumc1CyO3QDQQEWcDbaJfcSb3/h
	HJXtQ+EldwmBdjIPg51NANZUthAfjb+fQ8X203NxGv04mAw2rGPQOXsCXl2zNOMxPGQZ54wKEFH
	QjexAj4iu3gRibTKnVkV2L33PR2dvB1oBS1TOe1vREjs2EqaAe7oCbdmuaTFu9UuAuM9PmR8ttT
	VXGKEX8Wrp6MAwgW39yTC3s4zH9h+f5R9wBHStBbkf6L5i9qqmDVi1qmM3H7syZw8bnq7wMJFoN
	PtKH65YnCpsE0q8ShtLd2EWXFl3EIWWgqLFmwiLw4o9Mwx
X-Received: by 2002:a05:600d:1b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc279f8277mr54720325e9.5.1797004134851;
        Fri, 11 Dec 2026 07:48:54 -0800 (PST)
X-Received: by 2002:a05:600d:1b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc279f8277mr54719905e9.5.1797004134493;
        Fri, 11 Dec 2026 07:48:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm47785685e9.14.2026.12.11.07.48.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:48:54 -0800 (PST)
Message-ID: <22162415-b6c9-4181-b940-65b96f8c4e49@redhat.com>
Date: Fri, 11 Dec 2026 16:48:53 +0100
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
Subject: Re: [GIT PULL] bluetooth-next 2026-12-09
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261209172216.3169356-1-luiz.dentz@gmail.com>
 <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com>
 <CABBYNZLDZiNu0mmYgwhKVPDTo7zz4ULO=5uRUQLh8tsCyGaq5Q@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZLDZiNu0mmYgwhKVPDTo7zz4ULO=5uRUQLh8tsCyGaq5Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 16:14, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Fri, Dec 11, 2026 at 6:23 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> On 12/9/26 18:22, Luiz Augusto von Dentz wrote:
>>> The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60:
>>>
>>>     Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference (2026-11-24 11:54:40 -0500)
>>>
>>> are available in the Git repository at:
>>>
>>>     git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git tags/for-net-next-2026-12-09
>>>
>>> for you to fetch changes up to 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845:
>>>
>>>     Bluetooth: L2CAP: Keep credits from completing security upgrades (2026-12-09 12:11:10 -0500)
>>>
>>> ----------------------------------------------------------------
>> This conflicts WRT the current net-next; my resolution would be as follow
>> Could you please double check it?
>>
>> Thanks!
>>
>> Paolo
>> ---
>> diff --cc drivers/bluetooth/hci_qca.c
>> index 158f294c1890,f695fe3c70e7..492db07b967b
>> --- a/drivers/bluetooth/hci_qca.c
>> +++ b/drivers/bluetooth/hci_qca.c
>> @@@ -2436,9 -2500,9 +2500,9 @@@ static int qca_serdev_probe(struct serd
>>          struct hci_dev *hdev;
>>          const struct qca_device_data *data;
>>          int err;
>> -       bool power_ctrl_enabled = true;
>> +       bool bt_en_available = true;
>>
>>    -     qcadev = devm_kzalloc(&serdev->dev, sizeof(*qcadev), GFP_KERNEL);
>>    +     qcadev = devm_kzalloc_obj(&serdev->dev, *qcadev);
>>          if (!qcadev)
>>                  return -ENOMEM;
> 
> Hmm, I don't have this change in either the bluetooth-next or
> bluetooth branches. Did something land on net-next directly? 

Recently, only the PR from you.

> Anyway the changes above looks correct, we do have bt_en_available and
> power_ctrl_enabled has been removed, it is the devm_kzalloc_obj that
> seems to be new.
That change comes from:

commit 4dd10fbbeb9c33709edc89916e19c03c780a0751
Author: Kees Cook <kees+treewide@kernel.org>
Date:   Wed Oct 28 23:16:33 2026 -0700

     treewide: Convert devm_kmalloc() family to the devm_kmalloc_obj() family

Possibly your bluetooth-next base is a bit old?

In any case thanks for double checking, I'll use the above conflict
resolution.

/P
