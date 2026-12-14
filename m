Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273413;
	b=g1nR9TzWFhDCLxVLbDCUorr8R1hcgdIjepsVS/DRMyROyfTqXBIKITNLKpA6ggXuBUnX
	 iJUTrirFvMmDlXfpmU7nQvkk9CoIsf9i5h2vlmm7K/V/arKZk+2aVCqX6N3plqhnY57BY
	 It3yQRrED2oek3esiEUwwBQpIVonIm0HaLlEUuetmjbqjavKQ0hkX+8pEBobWdrvHoVex
	 noahLh5M4G9zxro38Tg8fRz27MznNE1g8nctijVQ+LQxiIGSU/v4MYydIOb9H0i2cEcuH
	 fdpBhjmWpf5uYEB2bxIW/6lcref3+BsBwr2dvY4Ch524esd4guMpmlEI9J729njU5Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Attachment-Id;
	bh=A3OpADTMnY77EByLl4GHE30epA5vXq5vfU4tbqFVuS0=;
	b=U9Jszm5Eprj1XBciqQSV49QdaQCtLqMRe8Z8UPgaJ894BFVotnAE1H3gnOKj1pVe5IG4
	 yi/RdNAUnuGxwXWxy2/SZHo6pX60nkucsblkgcgUbP7cTA8gQdheVlFjTaqeKcZy2Qo2p
	 gKr6b0Tl8Om+UJ1vVXo+iFE1eVbQSGO8IB8jrBsCLXVT+nOr0KIXepgkYze+CbGxgAWf4
	 DVS3YoiPQuUhSjSE8k+Joptvo5hFyQQM+UJScnLbO2DLizWYC+tGY4olALNF1sx5QaHbR
	 QKGQHpGqRiqi+0Sq/3HlyAe97q/zFeQrU+RC+PJgaVffitiO2O4ni3u1YTGi5zv1mYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByK3rKpZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73442606A321
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73442606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByK3rKpZ
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso215436e0c.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 10:36:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273412; cv=none;
        d=google.com; s=arc-20260327;
        b=cS7NX9X/ZdkcUvHakC+XHx31vKY/xbBQvlubPaBBppLW4j1MwTRxa9/ySCnYiPrLiu
         kEgx+nKP+yhq3EjTykxdHSLjAw6gc9eqzpBU1WoE4ErKPBa6jJBJlv6nXxlundM8avvx
         wZgMdKKixvYT7710NsuGQgKT4LxEnKLDgxFeoA4Z4knnfh4rOtTTB5lijDnRA7unQR9N
         buHvuJdwjKrjrW8pNKBt9XEhfJWnVAUs2iW16mqdYd0fOLDNfUt9dpUHx+Jzphc1sfs7
         x86ROGOlkH40Vw6B082ugOKNzJDmmEnfxIGpSb1KotmuSWNfDifvEkuoktAs2KGYpi9v
         7hMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:content-disposition:cc:to:subject
         :message-id:date:from:mime-version:dkim-signature;
        bh=A3OpADTMnY77EByLl4GHE30epA5vXq5vfU4tbqFVuS0=;
        fh=oc9LUtNdsi2B9HNQBJyYuZvhmx8hhhZrum0tfxRr8aw=;
        b=OU8ivbLRDm0e2C5Zz8kjNvy6dguMDYM3AM0YBtt7GfKXJSvGi7x2O+HA9WkrpTRB2t
         KcTrvLv+xE1U33pwvnKYbD/3NSuJnLOiHA6Q9GAzcGUGK5HN3pClSDDTRNKweQP6HoF7
         mFr/I/UAdQupX/lUfj8sZYThjSyOOEnqVcjO3X+FikxxCtiYNZ+AECAfJnLnSrrpk9Yk
         8i3SYATqCV8opECApv04s3C44TbB0bdABceXvlE4Vk2nGvRVdkx3HiaT7nyAXQJZM3Bg
         guplZ5OYvGg9Z6eVM/kXBiRTzFv1qKjNs3Qsu9IPrBye2flZIgbgQRNXOerNeQo3HxFS
         2nNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273412; x=1797878212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type:cc:to
         :subject:message-id:date:from:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3OpADTMnY77EByLl4GHE30epA5vXq5vfU4tbqFVuS0=;
        b=ByK3rKpZKraSygJ+Ni9ouDBWJOjHqO3DTKug0xWkLlYgYYiB6yTL506lIoXrnbu8cO
         vSYnUzY9Fq8M50ROe/B2jLuvPUP62itTgMBYn5rE/vXNH0VwXmZRxlRWzl1MogbHv5AX
         OtS+ftgTnHDfi9YWWqHFsywqRvAX6mW3685ivI2DfZGdSnXX7KHnuoBn+gXgNbYjtRik
         Phqk0tt9qd+EHFwmakRV+zdRANvDZKuMtFVkX4TVYXB3R+vLcRZ6m/jSVFDRRklpSDRx
         jED4lMyOTmK9FYl9tK2hGfdBLxmPcNwnaIR03IrlcEtXTV30aCN5Y/P4S5641prgYalq
         WdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273412; x=1797878212;
        h=content-transfer-encoding:content-disposition:content-type:cc:to
         :subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3OpADTMnY77EByLl4GHE30epA5vXq5vfU4tbqFVuS0=;
        b=WgI5n8ynT0RFLFNCuf063g17SQ502IP0ETieOrOs2lKBuoahcOrIO0M975l9Gmaovz
         WGi5gdqAc7FkYX3U272x7gsTSdlHz/A4LbZjFSndIroGyadF6ejHPod93D8oBNezhf/1
         WCOZPyKKbYNo56HO0/D1TeXjVIGiKEafy3CXf3OsaV8JWEyvV5FuO//GNwBqRbSv5Ksw
         b+3zWg3Y8Qv+ekFrpip5TJeii1EU1JwOwI8DfPJIJ5i3ESs0rQYvYlRpfrCGBa5ao7FG
         VyyDOEHX7rNJPhB8GDrFqmyyqXvMgfIrF4nqpXJJ/1bk8AeNpYAnzcImHL4Hm67V8/dk
         ImXQ==
X-Gm-Message-State: AB4q+uGMwrESlkKrHSHyBkdSJ/el/odoFgJMAHyCHv/oLRdRMbiZEwHW
	320Xkxjqt/Bu7DmKsqDGv3OsVI2m+UinhgqYbPIrak6uewdH/bSRFIRgvNoOn74X/xC7rb0TX32
	Nb89+xL9wPLdqjLN3HTbPEYhZ/92Fbbbh4g==
X-Gm-Gg: AZFdTZf42GsqZbaQWkUUd1YURji4M+3da3EZPsF+/NPcNhQqszSlgHpbfXsl+0hx19o
	RwoTccRm4Dg8D4evcjZX4glDq9KTbZ6Wv6OZgv/hU6BqHkq2Borif0ZUfKNIHjIth34m2qEGZAl
	UBpEI3kLmpsMVoZW1dlRT/gfFx0PcabCM49itJYTWAjgRKfeJKjlIKOtVWsVLBq2lRZ97us2kVV
	J3TupPtD4llvH/xwmPFbe8u/Sq+Cs9PLrDno2OrvLaMmU9vBE52JB7UsYzUibl9ZYs6gk03xudO
	PFFkQFShUlcqJT4LJ4XIBa9q1rdiePGoNDHd/6O4d5WX55cUQhqrxjBvnnzrbK9/QyMdNX8AqbY
	uRKMfnBE2wTLV96uGORc1TPsm51YZwEa65jOHNizoDSRDGsMTSAPQPQiiT9qLOcXVM4+nla/t+W
	gKbQf3v2CPF19qJ5k7eGajnD7APvm9qBQdSPoIJKDuslZWJCj+0ylnCwbPEg+6OSQAGKnOynlWm
	Q==
X-Received: by 2002:ac5:c5aa:0:b0:5f0:45ac:37df with SMTP id
 71dfb90a1353d-5f19ef52a90mr269661e0c.4.1797273412448; Mon, 14 Dec 2026
 10:36:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:36:51 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:36:47 -0800
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: David <volcmen@gmail.com>
Date: Mon, 14 Dec 2026 10:36:51 -0800
X-Gm-Features: Aa3M54reqSZ5WlHQCSPmr4fEjBheWkwQ5b4O122DrH6NSQYLQ9fcGb9j3VSlegU
Message-ID: <CAP_gZfKz6hLTsYB2r+32i3FYnRcGL+v12-MnfhHjsokRBvnQRA@mail.gmail.com>
Subject: [PATCH v3] Bluetooth: btintel: Avoid completing an exception dump
 without payload
To: linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/x-patch; charset="utf-8"
Content-Disposition: attachment
Content-Transfer-Encoding: base64
X-Attachment-Id: 6e3f89c6cb409f0f_0

RnJvbTogdm9sY21lbiA8dm9sY21lbkBnbWFpbC5jb20+CgpidGludGVsX2RpYWdub3N0aWNzKCkg
c3RhcnRzIGEgZGV2Y29yZWR1bXAgYmVmb3JlIGNsb25pbmcgdGhlIGV4Y2VwdGlvbgpldmVudC4g
SWYgc2tiX2Nsb25lKCkgZmFpbHMsIGhjaV9kZXZjZF9hcHBlbmQoKSByZXR1cm5zIC1FTk9NRU0u
IFRoZQpkcml2ZXIgaWdub3JlcyB0aGF0IGVycm9yIGFuZCBzdGlsbCBjYWxscyBoY2lfZGV2Y2Rf
Y29tcGxldGUoKS4gSWYgdGhlCmNvbXBsZXRpb24gYWxsb2NhdGlvbiBzdWNjZWVkcywgdGhlIGR1
bXAgd29ya2VyIGNhbiBtYXJrIGEgaGVhZGVyLW9ubHkKZHVtcCBhcyBjb21wbGV0ZS4KCkNsb25l
IHRoZSBldmVudCBiZWZvcmUgc3RhcnRpbmcgYSBkdW1wLiBGcmVlIHRoZSBjbG9uZSBpZiBpbml0
aWFsaXphdGlvbgpmYWlscy4gT25jZSBwYXNzZWQgdG8gaGNpX2RldmNkX2FwcGVuZCgpLCB0aGUg
Y2xvbmUgYmVsb25ncyB0byB0aGUgZHVtcApBUEkgZXZlbiBvbiBmYWlsdXJlLiBSZXF1ZXN0IGFu
IGFib3J0IGlmIGFwcGVuZCBvciBjb21wbGV0aW9uIGZhaWxzLgpUaGUgYWJvcnQgaXMgYmVzdCBl
ZmZvcnQgc2luY2UgaXQgY2FuIGFsc28gZmFpbCB1bmRlciBtZW1vcnkgcHJlc3N1cmUuCktlZXAg
Zm9yd2FyZGluZyB0aGUgb3JpZ2luYWwgZXZlbnQgdG8gdGhlIEJsdWV0b290aCBzdGFjay4KClRl
c3RlZCB0aGUgZHJpdmVyIGZ1bmN0aW9ucyBpbiBhIGd1ZXN0IHdpdGggYSBzeW50aGV0aWMgSW50
ZWwgZXhjZXB0aW9uCmV2ZW50IGFuZCB0aGUgSENJIHF1ZXVlIHdvcmtlcnMgcGF1c2VkLiBXaXRo
IGNsb25lIGZhaWx1cmUgaW5qZWN0ZWQsCnRoZSBvcmlnaW5hbCBkcml2ZXIgcXVldWVkIElOSVQg
YW5kIENPTVBMRVRFIHdpdGhvdXQgYSBwYXlsb2FkLiBUaGUKcGF0Y2hlZCBkcml2ZXIgcXVldWVk
IG5laXRoZXIuIEJvdGggZm9yd2FyZGVkIHRoZSBvcmlnaW5hbCBldmVudC4KVGhlIHN1Y2Nlc3Mg
Y2FzZSBxdWV1ZWQgSU5JVCwgcGF5bG9hZCBhbmQgQ09NUExFVEUgaW4gYm90aCB2ZXJzaW9ucy4K
Ck9wZW5BSSBDb2RleCBhc3Npc3RlZCB3aXRoIHRoZSBhbmFseXNpcywgaW1wbGVtZW50YXRpb24s
IGd1ZXN0IHRlc3QKYW5kIGNvbW1pdCBtZXNzYWdlLgoKRml4ZXM6IGQ1MzU5YTdmNTgzYSAoIkJs
dWV0b290aDogYnRpbnRlbDogRGlyZWN0IGV4Y2VwdGlvbiBldmVudCB0byBibHVldG9vdGggc3Rh
Y2siKQpTaWduZWQtb2ZmLWJ5OiB2b2xjbWVuIDx2b2xjbWVuQGdtYWlsLmNvbT4KLS0tCnYzOiBS
ZXNlbmQgYWZ0ZXIgbGluZSB3cmFwcGluZyBicm9rZSB0aGUgaHVuayBoZWFkZXJzIGluIHYyIG9u
IHRoZQptYWlsaW5nIGxpc3QuIE5vIGNvZGUgY2hhbmdlcy4KCnYyOiBSZXNlbmQgd2l0aCBpbnRh
Y3QgdGFicyBhbmQgbGluZSBicmVha3MgYWZ0ZXIgdGhlIG1haWwgY2xpZW50CndyYXBwZWQgdGhl
IHYxIGRpZmYuIE5vIGNoYW5nZSB0byB0aGUgaW50ZW5kZWQgY29kZS4KCkJhc2VkIG9uIGJsdWV0
b290aC5naXQgYjg4OTc3OTJkNzk1LiBCdWlsdCB0aGUgb3JpZ2luYWwgYW5kIG1vZGlmaWVkCmJ0
aW50ZWwgbW9kdWxlcyBhZ2FpbnN0IEFyY2ggTGludXggNy4zLjctemVuMS0xLXplbiBoZWFkZXJz
LiBUaGUgZ3Vlc3QKcmFuIHRoZSBzYW1lIFplbiBrZXJuZWwgd2l0aCBpdHMgcGFja2FnZWQgQmx1
ZXRvb3RoIGNvcmUuIEEgdGVzdCBtb2R1bGUKY29tcGlsZWQgdGhlIHJlbGV2YW50IGZ1bmN0aW9u
cyBmcm9tIGJvdGggcmV2aXNpb25zLCBpbmplY3RlZCBmYWlsdXJlcwphdCBjYWxsIHNpdGVzIGFu
ZCBjaGVja2VkIHRoZSByZWFsIGR1bXAgYW5kIHJlY2VpdmUgcXVldWVzLiBJbml0aWFsaXphdGlv
biwKYXBwZW5kIGFuZCBjb21wbGV0aW9uIGZhaWx1cmUgY2FzZXMgd2VyZSBhbHNvIGNoZWNrZWQu
IFRoZSB0ZXN0IHN0b3BzCmJlZm9yZSBkdW1wIHByb2Nlc3NpbmcuIE5vIHBoeXNpY2FsIGNvbnRy
b2xsZXIgZmF1bHQgd2FzIGluZHVjZWQuCgpUaGlzIGNhbWUgb3V0IG9mIGEgc2VwYXJhdGUgaW52
ZXN0aWdhdGlvbiBvZiBBWDIxMCBkaXNjb25uZWN0cy4KVGhlcmUgaXMgbm8gZXZpZGVuY2UgdGhh
dCB0aGlzIGVycm9yIGNhdXNlZCB0aGUgZGlzY29ubmVjdHMuCgogZHJpdmVycy9ibHVldG9vdGgv
YnRpbnRlbC5jIHwgMzkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLQogMSBm
aWxlIGNoYW5nZWQsIDMxIGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0
IGEvZHJpdmVycy9ibHVldG9vdGgvYnRpbnRlbC5jIGIvZHJpdmVycy9ibHVldG9vdGgvYnRpbnRl
bC5jCmluZGV4IDRjYzUyNzMuLmU0M2NlNTcgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvYmx1ZXRvb3Ro
L2J0aW50ZWwuYworKysgYi9kcml2ZXJzL2JsdWV0b290aC9idGludGVsLmMKQEAgLTQxNjIsOSAr
NDE2MiwzNiBAQAogfQogRVhQT1JUX1NZTUJPTF9HUEwoYnRpbnRlbF9jb25maWd1cmVfc2V0dXAp
OwogCitzdGF0aWMgaW50IGJ0aW50ZWxfZHVtcF9leGNlcHRpb24oc3RydWN0IGhjaV9kZXYgKmhk
ZXYsIHN0cnVjdCBza19idWZmICpza2IpCit7CisJc3RydWN0IHNrX2J1ZmYgKmNsb25lOworCWlu
dCBlcnI7CisKKwkvKiBEbyBub3Qgc3RhcnQgYSBkdW1wIHVubGVzcyB0aGUgZXhjZXB0aW9uIHBh
eWxvYWQgaXMgYXZhaWxhYmxlLiAqLworCWNsb25lID0gc2tiX2Nsb25lKHNrYiwgR0ZQX0FUT01J
Qyk7CisJaWYgKCFjbG9uZSkKKwkJcmV0dXJuIC1FTk9NRU07CisKKwllcnIgPSBoY2lfZGV2Y2Rf
aW5pdChoZGV2LCBza2ItPmxlbik7CisJaWYgKGVycikgeworCQlrZnJlZV9za2IoY2xvbmUpOwor
CQlyZXR1cm4gZXJyOworCX0KKworCS8qIGhjaV9kZXZjZF9hcHBlbmQoKSBjb25zdW1lcyB0aGUg
Y2xvbmUgZXZlbiBvbiBmYWlsdXJlLiAqLworCWVyciA9IGhjaV9kZXZjZF9hcHBlbmQoaGRldiwg
Y2xvbmUpOworCWlmICghZXJyKQorCQllcnIgPSBoY2lfZGV2Y2RfY29tcGxldGUoaGRldik7CisJ
aWYgKGVycikKKwkJaGNpX2RldmNkX2Fib3J0KGhkZXYpOworCisJcmV0dXJuIGVycjsKK30KKwog
c3RhdGljIGludCBidGludGVsX2RpYWdub3N0aWNzKHN0cnVjdCBoY2lfZGV2ICpoZGV2LCBzdHJ1
Y3Qgc2tfYnVmZiAqc2tiKQogewogCXN0cnVjdCBpbnRlbF90bHYgKnRsdiA9ICh2b2lkICopJnNr
Yi0+ZGF0YVs1XTsKKwlpbnQgZXJyOwogCiAJaWYgKHNrYi0+bGVuIDwgNSArIHNpemVvZigqdGx2
KSArIHNpemVvZih0bHYtPnZhbFswXSkpCiAJCWdvdG8gcmVjdl9mcmFtZTsKQEAgLTQxNzgsMTQg
KzQyMDUsMTAgQEAKIAljYXNlIElOVEVMX1RMVl9GQVRBTF9FWENFUFRJT046CiAJY2FzZSBJTlRF
TF9UTFZfREVCVUdfRVhDRVBUSU9OOgogCWNhc2UgSU5URUxfVExWX1RFU1RfRVhDRVBUSU9OOgot
CQkvKiBHZW5lcmF0ZSBkZXZjb3JlZHVtcCBmcm9tIGV4Y2VwdGlvbiAqLwotCQlpZiAoIWhjaV9k
ZXZjZF9pbml0KGhkZXYsIHNrYi0+bGVuKSkgewotCQkJaGNpX2RldmNkX2FwcGVuZChoZGV2LCBz
a2JfY2xvbmUoc2tiLCBHRlBfQVRPTUlDKSk7Ci0JCQloY2lfZGV2Y2RfY29tcGxldGUoaGRldik7
Ci0JCX0gZWxzZSB7Ci0JCQlidF9kZXZfZXJyKGhkZXYsICJGYWlsZWQgdG8gZ2VuZXJhdGUgZGV2
Y29yZWR1bXAiKTsKLQkJfQotCWJyZWFrOworCQllcnIgPSBidGludGVsX2R1bXBfZXhjZXB0aW9u
KGhkZXYsIHNrYik7CisJCWlmIChlcnIpCisJCQlidF9kZXZfZXJyX3JhdGVsaW1pdGVkKGhkZXYs
ICJJbnRlbCBleGNlcHRpb24gZHVtcCBmYWlsZWQgKCVkKSIsIGVycik7CisJCWJyZWFrOwogCWRl
ZmF1bHQ6CiAJCWJ0X2Rldl9lcnIoaGRldiwgIkludmFsaWQgZXhjZXB0aW9uIHR5cGUgJTAyWCIs
IHRsdi0+dmFsWzBdKTsKIAl9Cg==
