Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.132.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761936;
	b=4C6i8eeBqHJHJVSR+5PpeRUFCZrGeyF/enEB580eNrKmYeFkaQGiMSCAyitTUogFBhvt
	 kwrXaK+dDNojoK9dgVveNSH0ePL2Mwjo7CvrCpg8bmOfHkQY3FJ1V4RcXLwduafc7GUAU
	 4RhiQO1z2dc71yeCbM8v1sM4J9iDqjUZeHdMZdxMg4c3hc+hD3NwKLkS0iNHV/6jGHG1I
	 KxjAIQKxrxSGk+GswH3RHjXY65VFYKY9josiwznzzPRTtEq78ok3w9kCW0oaFN3FbubMP
	 UWBVYpXVf5ARhzoPCumkBTlHdIAdiUa8PenhlHa0Vcl7+KByoXQxlJ4/4yanvA0Taew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761936;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=OvafW3h8SxIJ10RoVMLa7owKd8Eu1ewdQBi4WO7j8Rs=;
	b=SxodfWtlwitd+ok2zMkG7XLU1Vkd6rckOq7T7fhCOjKP3ajfcO6uR/mNzaPzz7dcN+14
	 DjZ2c2dnrfN+Q8EvgpNxfakiRwQtid1jXTA5dFhTXpOo39vD6PZ5h0FK6HDJN63l5z2lr
	 j/dhFdcN+7IiBjH1oWYhltymFvw9+zKiPekrWhQOR4cLAncC93dWX32Iv5FL3xJd10iGt
	 hnwOx/sakyyUo7wAEvl9mYbUtkRFCJ3S/Pw5zgXgTleGMqiX/Kqh4DGjlOHq6IE5XtGOT
	 uGSyopunMF5Nkh4FxyufPJvy57rNhlOw2AL5i5KP5jERR75HmWtOyjaxMNHIIkNV5ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=VX2aemG3;
	arc=none smtp.remote-ip=74.6.132.124
Received: from sonic314-14.consmr.mail.bf2.yahoo.com (sonic314-14.consmr.mail.bf2.yahoo.com [74.6.132.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775F0606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 20:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=VX2aemG3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796761934; bh=OvafW3h8SxIJ10RoVMLa7owKd8Eu1ewdQBi4WO7j8Rs=;
 h=Date:Subject:To:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=VX2aemG3t/uCHY2kUWtLiQ37C+Ne28Lf6vaecQ5qyl0G6xJRmcCHvDpSShZMRliF4wWlHiyzf36
 d9abp0u/5fyo72KlNTI1lP4Oqzt6n5WgtR50ituzBeDqjdGk4+zmNvpQxgi+lUiwxN6GUmq2gDRw1
 Igy6ELky/EUu3Uafe1NjjbvdMKg4DZi7ZSOZxQyiEswkSGFruHaJb70BIwGnVX7TxRVscu4lLx0tS
 zuKp3NbxKEGOKxk/GpF4vKTJfMAZAK+waibizo3g/dLQ+fUbuDrhJ84J1bTnw9M2hkUKgjPQ/Gzky
 8NnaeA2tKoksz59JT0UnqIjCfpZYUjeyf+ZA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796761934; bh=RDmgi17Ym8j1uhfVbaB/L8vl0IZktGVv+X4DkrR4ilg=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=KSikr8/GL8Cpe7u9c4av5dtIiMi
 gC1cN+VA0Cz4sjJLJhmX32P1N1ulf0WfZirPCdpwKwO6htRRKdlpT3pIlCmvlP8Lf4I6k8HPGHSe9
 KPxU/VcLdQ+kHmJ0u36NpwpovNoV85xATgEgnn23gdz2/Kxfua4kO5RvtUdJNQHU6bwvPGOzVc6m1
 CCLHBI0K8s44KhOAl0+FyLMOeDkcuw9ygjRPevtSxLtl81Ec3eDT/0bKUHUtX+tOvmE60E9ceuqwx
 7jGHOPCGLZ5l6RZaAUXX5Qr0Oxxlhxcz0Z97rZMTM9oZ8Hw38k6cQ7Va/InZOin2Fao4F1qoMe47B
 OhYYHaA==
X-YMail-OSG: eCg3M8sVM1ncuPkbPE1o8ZyUWhjWKANy7uuuAL93ofcMvUA9M.YmwBy3a2Y0x8s
 pjEVKqT3PnEmMTSTd4oL4HUCI_hczfLM_xOwEZmy_c_RhjAB6sOzw5bEbMYRxTcyrh7pn.ePbf86
 bCKTdxAMcgKRVicRIO__90CBDM.GX9sx7LHUTP95Wy4_rnf4CS.cOZusNv4q3oIWZuq74nNC_ub_
 4Tv4.ZOdm_8KErNwmjWg1hJ4h.mDs6L8AHOT_6.1vQvSCGIQWXuqWh8hErNlzY1H2GeYjVvhIk3d
 ySsXKJ8kOINA2_86zttbOEg5eIzpNuP8mh3arGizPazaYOm0UN3Qf6phzkdwdWVT_cQSec0w5AYC
 kQX8zOrJQNawYXIKVYhj9kQV5HOR0A4FPe2MS0ofnp71p7kmTFcu3gweSH7cJqiF1D9Y6idSmmIl
 V30GIT9USYe3g96xax1l5GytlIrM2hR3ItEj7JnSzFke_iKBGLg2fMUheQ6N5ZqkOW4iYEwkybH0
 O5NMsMS1xyxFpU8aTNYSyt14rX35IruxjhXni36tBq_ukhcwgEYHWC0oqAPkEIEaBx4Z7cbrfnUM
 uRN8N7wlHNbLzqhcLt4PVPXZso2iExmtyzP44s.pvOETU1LkNXHwnB5pPmU9B50lARCtVmIT4BaG
 hu.nr.AHZ_Z0emJjfiguZeDfpDeNWf3A8fKxpK8Ufr9Vr4ujZEDcJCtY5DQVnMeDi7k0FSH3Ion7
 fezJxPPW97QDXs4idwLKJSmJjmN7hTdnqcTx1OTUxCpXbgbEMVmvWiV4zDC1X0b7cI8DZwojFYFI
 QrXykto51MzI36B9zMu5FOFskOgyBPUkiLVVhpOkoefLTA8f_9E43JiPKDnmK15HkyIMMd0SqpsM
 LKRTQdUeTQm6YnXxLqoQyPI69IJoifUKWmqVgQDkpBcl2bxjuuCuQAifsrF6n5OgEF1K0pKL8FW_
 JA53pU6UqU06FIKqS2jRnd2ZnMjvH9zG8Q_bzM6jSCprbbQPxZwG.v4D7r54z5qOYcr7SQ.ct1yh
 zScEHVD0Dr4YQ50PiEPTRF6LLAKiiNSwoJK5pMr5Gxb0HiushgL4BjqfceqGggTJ4yvQcrmiYmjh
 hQ96BZWm41DSLg2kYbgAPSR0i2UnoJ9xIkOXtmnxiyMnrb1FGD03AAECMZTUXeKjKxpUa.NOhOPT
 Ld4NIWzWfeMDqqPfMOljaEGb1rsssEPZlXljLYKx_hETYLKJS.S1wIJ2w2AAN9pHvu9ygqrBSO1C
 SesLRn_qNdTKGpuNNfXGvdScIYMxDe9ySwC.mFj0675yj982EmehlC.v6OVCQF6pvUbu14uM59Ce
 9OW2iD4DDqQxILTNMja.GKJGWsmpR35rtOaQ5PUugTiIhfwNr6YwS8G0Z8C88ykveI8uvx34PjhF
 U8Rv50v.8YaOAWOPibkZ6TMVm6UYwlKcvlgHxActF92UD7I4TNiNcLr9ZEf3RD8JZEO9mSP2h6i2
 TG0I94QmrcJ2FbQdQmihVoV79XLBcu8vjcrKBH4502QKWBUv4ERL8pc8zA8ZDvRHxpyymjsUQi.h
 7OPS0dJwov0xLdsHovnHwOKGd4F7UyKHwUOvuHaKFhlpXSKUdqGZbktasybqycNv9vXnJ8Hs876c
 ckp9RhKo7A3XzqHR9gi5sFh1leOMaGgyja5AkUl39bvtff4MK21._Y_CJf74Vgi6faGLS7MqRwlJ
 EzEhZcNinL.rUsyQSmdZnXj2FAXg_7tf4sFXWqncqqTY_4NoEKz1Mcw5vZx9Nld1nf2M3i0_wM38
 KkpvbvPsnzWN0tjVpfyJhh66QNQQwAnHnmy_LiEqVbx4ih06.HrV.X9.OMGWNvXjNdUL1tf1BMyE
 ZhVMDjxt3Km6WX4RN7pHXKWPbbBk0PEZREF0jOyFnBAjW3DitdWcvAsuZOZUDyainpOfbPcdoNRh
 FcQWKzpKdCtkRGRkDCuCIzwZlWYD.oWh5IpzBvZlLZZSIHm5gVFEFtn.11temTXZXeMWFVC.Sv7V
 U8eZRtl.2rhXqGHK78f4Y5A_cJrjmk8gNrw2CTPgXyXItrXSnSWrFCvrP62UAiiLJCu9.Il1xDke
 rrzPHqurXnMQ7G7AQMftDzGFQFmSzr3l8yDttVjiwHA8hmUuRMS3bX4eLP2.6pSlxqrdsuIsRxUf
 pouJhZWcTHbAW86lz9v1IAw8icJJSCs_NV6J8P4KPn8IOQgUirXL_6t3l_oHTcpTGvCJQI7QC4XP
 BcXxq3yE3hDLkEgv2kb1kUtzdgb89yHNW_AhJcEI1BF8-
X-Sonic-MF: <deaner92@yahoo.com>
X-Sonic-ID: 6e333311-df1d-4936-a283-2556d07ed809
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.bf2.yahoo.com with HTTP; Tue, 8 Dec 2026 20:32:14 +0000
Received: by hermes--production-bf1-8768df57c-5bm8g (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID b6afb5f09116549834e5147a5a997825;
          Tue, 08 Dec 2026 20:32:09 +0000 (UTC)
Message-ID: <1d435da6-bcf6-4acd-86e6-517077c86ee1@yahoo.com>
Date: Tue, 8 Dec 2026 15:32:08 -0500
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
Subject: Re: [v2] Bluetooth: hci_event: Ignore BR/EDR-only events for non-ACL
 links
To: linux-bluetooth@vger.kernel.org
References: <20261207050802.549876-1-deaner92@yahoo.com>
 <6b16e631.3c4bd951.62a9f.5d5c@mx.google.com>
Content-Language: en-US
From: Jeremy Dean Clifton <deaner92@yahoo.com>
In-Reply-To: <6b16e631.3c4bd951.62a9f.5d5c@mx.google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Luiz + BT reviewers,

The netdev sashiko review of v2 goes further than the v1 and my local 
Sashiko went.
Besides Encryption Change and Key Refresh Complete, (I left out of v2) 
it points at an Encryption Change with an error status, at
hci_cc_read_enc_key_size(), and at the command status handlers, all of
which drop a reference on a link in BT_CONFIG without a link type
check. I had not looked at those before sending v2, and filtering
only the BR/EDR-only events cannot cover the ones that are valid on
LE links.

So I plan to send a v3 that fixes the ownership of the reference
instead.

le_conn_complete_evt() would take a hold when it puts an LE
link in BT_CONFIG, the same way hci_conn_complete_evt() does for ACL
links, and whichever handler moves the link out of BT_CONFIG would drop
it, as before a106e50be74b. The hold taken by
hci_le_read_remote_features() would stay as it is and still be dropped
by le_read_features_complete(), so the link is kept until the request
finishes. The BR/EDR-only event checks from v2 would stay as a separate
patch in the series.

-- end of AI generated message --

Let me know what you think about this, since you may have a bigger 
picture in mind for this system. This is the kind of fix that,
I think could turn what looks simple into a never ending chase.

Alternatively, what would you say to making handles always-unique (no 
duplicates). It could make things easier here. Is that a reasonable 
route to consider?


Jeremy
