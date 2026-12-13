Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150904;
	b=X2OeYC7eKYfLFNg1j0Sz8J4Ts6MsQcYpJk+yd7rqulQLqxcmkR+aWj17UgI0qc6PgKwL
	 sSXneRuhrlPTLNTzCsT91guISVDeudc93Dgcp9H+UBdiiwvOkztO031gTbRurARy45ecv
	 +0NvumdwSsGDDV7uqOywWkp2yulF708CMcZm2qbsv6dEHPVB7I2YExWEec+h/NXjz2Ghy
	 P/7CZOuNLF0G63scnNktjcUdKj750GLzKBj8LeGdPVu+6V/pCLwAJmrwbVv5ffHnBaur2
	 ntcBktwOs7iQeG4GTpQUNPOy+9g0SCdtyNBqIe/zdo9azazM6SEv8su6jMtlUEjhAtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=OKIx1MFsvcsrTd0sp+e2uvSTCpxShSKdepodrnmaVMY=;
	b=OH6z6KkWWe26XCRdoJ+tt+lGMMqBq3tO0RdPH85w9HWe1CjngBSAX3TC7b/xkNi3BGdk
	 ya5C/ihpIJKzbJGaXf+lTjdh5Gug96ZECE4W5PbLR6EKx9Tk20VmPYZNiU/c/0DFCYOuA
	 SWk8rpF5icZDk0M/BH8TicuGfbCKXr+Inh1lAxkBnNIYfmPVzxoMY7Z7ihoWCsxdgOo1p
	 7xGJz74u/AVV9GrtQzCrMPGX4waH/uiHZ1jlpeIOK8ncAv9+v7l/QQsenQEEg9X4be6sv
	 6sBbhh5BSG8VcSborh5DdRDXq32n14BhcsUWBABCJbgbgLJ9ysl/HCDgYnnSj5fVp4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mjxygi34;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8B4607EE24
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 08:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8B4607EE24
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mjxygi34
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-717080a2d50so3139194eaf.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 00:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150903; x=1797755703; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OKIx1MFsvcsrTd0sp+e2uvSTCpxShSKdepodrnmaVMY=;
        b=Mjxygi34+BQu9TEBYq8xyDk03SdM6OPRRhfqSMGp+eLrviaOC5SuqBxHbAR7KSOrRn
         vqUzsa4hnqiL0Ue3Z8XPUNvQK+yRtM2R6jI3f1SZ7Va3mWw1YxULDH6p67zo1/x7mhSx
         +UdX61G/nHvf3fdoAS3+2aikQc1854VRKDXnrqB+h3SdHcEerH+1iLw5XEnibBjJPLRs
         V9MAcs8sZOqzPet+lctMK96iWlmmITZL39zaVLXoC9JUSQbaHucwedBvLWK2ggN2qvqu
         gHvuh1+lYgCaiRip7o3GFgibN2wB1i2nEh9jNLjn43c3M2Obz2ghk1uFjuO3OlqNTMDL
         eGSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150903; x=1797755703;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OKIx1MFsvcsrTd0sp+e2uvSTCpxShSKdepodrnmaVMY=;
        b=vTrrkXErgfahDlLpp7d8D6dYMWnWM1gQ4hHMVdIfJjyLzA8MCdugwIdIoRmcFgWQGJ
         nWndLkBeABstqCROKTOiMlFq9JOtuSK3Do7ttR9pLLZWg6XHAzepWpit6n5Y/N8/vR4V
         1uwRE8KGQlTggCsrZEtOgFVpw1IT2L+MtFN1VqA4WXSVtRJ1EWLA1mWLKODda1yqSHwc
         SM5TuO0+cPf1mL5Pw4vgh6LcpRgC7UJ0rjJ4pjXKJVQv5HNGfpZEnULzL2AUrSNRfWW5
         cFNTc/bPHHYt1mJqSfXZnmDO0H2fMVHPkQZgk+/Cy7Zw+nodyRPeixDlq3Y6E0V+Si7f
         WaLA==
X-Gm-Message-State: APuU4Z/kq9hdZFJrxh9cK/wwQjGsgGk/OvhW7wriq5s2g2kL3Hp2xghH
	Vhsc6hE/SB4QnrdM9tgDpuVafTbu3Ljwce9V7wFJithNaOZqR0t7ey8s4OsIXGEI
X-Gm-Gg: AZFdTZcFUMyqJFX6pRLASIrADta51f/7q64uAO3dSouDhSpIUfQRt8Sxr1ogr1x7x92
	KKccjzDg/cxVnS++K1D2GSK+yVRX1HXM8di86KZMZDAaEJYLMxw8pYHLV+Rz0XIxp3rUnmXIHPm
	VBp4O8xzJwvN9aCLU8rARqir5ZfmedRFfwOBvC5lq2a+UCrjJ9Fln+toygFv4xJ+uxQ9zl0/cQd
	nJOznoLe6GuFxbFKTiiusdWwCKccQL7Zp8uQg5Kg4/GFJu+AjI8Sf9/U4QvZJ+FblbDHUYWRhMI
	nu6oktPImTME//id6pFq/j5oZgJDRcytBdj61Nq4NIRJsAjUksUMj6vfHV4dPqnTNw3XRX4WQt4
	xnt0AtEN6jaaMbaaM3JAaOqdnFUbmctS3Ed8rRfCYJ7kPyizZqBuPrfY0rqUJU0wsaviDL9z/jC
	ko9nH4FmLz9gUfGxvQHPd7nk4U+A5ZloYJo/iqAPKEynHlmM9cv3s0zZaaDGBms18BvwiN6KS7Q
	Dg5AUjXH7GDwWc6xoM3FAqirwGr/2tNFVvYGsXmQD9yrmofGgAJM308dAOZcpda
X-Received: by 2002:a05:6820:1620:b0:71c:407b:c5ae with SMTP id 006d021491bc7-71c623d8654mr2991549eaf.44.1797150902727;
        Sun, 13 Dec 2026 00:35:02 -0800 (PST)
Received: from [172.17.0.2] ([172.149.32.162])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dacfe34sm4077559eaf.7.2026.12.13.00.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:35:02 -0800 (PST)
Message-ID: <6b1e58b6.9e649e5a.11abe1.f71e@mx.google.com>
Date: Sun, 13 Dec 2026 00:35:02 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7571616677064931670=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, mo@mowerk.net
Subject: RE: Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
In-Reply-To: <20261212220803.571116-1-mo@mowerk.net>
References: <20261212220803.571116-1-mo@mowerk.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7571616677064931670==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

VGhpcyBpcyBhdXRvbWF0ZWQgZW1haWwgYW5kIHBsZWFzZSBkbyBub3QgcmVwbHkgdG8gdGhpcyBl
bWFpbCEKCkRlYXIgc3VibWl0dGVyLAoKVGhhbmsgeW91IGZvciBzdWJtaXR0aW5nIHRoZSBwYXRj
aGVzIHRvIHRoZSBsaW51eCBibHVldG9vdGggbWFpbGluZyBsaXN0LgpUaGlzIGlzIGEgQ0kgdGVz
dCByZXN1bHRzIHdpdGggeW91ciBwYXRjaCBzZXJpZXM6ClBXIExpbms6aHR0cHM6Ly9wYXRjaHdv
cmsua2VybmVsLm9yZy9zZXJpZXMvMTI0MTQ1OC8KCi0tLVRlc3QgcmVzdWx0LS0tCgpUZXN0IFN1
bW1hcnk6CkNoZWNrUGF0Y2ggICAgICAgICAgICAgICAgICAgIFBBU1MgICAgICAwLjczIHNlY29u
ZHMKVmVyaWZ5Rml4ZXMgICAgICAgICAgICAgICAgICAgUEFTUyAgICAgIDAuMTEgc2Vjb25kcwpW
ZXJpZnlTaWduZWRvZmYgICAgICAgICAgICAgICBQQVNTICAgICAgMC4xMSBzZWNvbmRzCkdpdExp
bnQgICAgICAgICAgICAgICAgICAgICAgIEZBSUwgICAgICAwLjMwIHNlY29uZHMKU3ViamVjdFBy
ZWZpeCAgICAgICAgICAgICAgICAgUEFTUyAgICAgIDAuMTAgc2Vjb25kcwpCdWlsZEtlcm5lbCAg
ICAgICAgICAgICAgICAgICBQQVNTICAgICAgMjkuOTQgc2Vjb25kcwpDaGVja0FsbFdhcm5pbmcg
ICAgICAgICAgICAgICBQQVNTICAgICAgMzMuOTUgc2Vjb25kcwpDaGVja1NwYXJzZSAgICAgICAg
ICAgICAgICAgICBQQVNTICAgICAgMzYuNDkgc2Vjb25kcwpCdWlsZEtlcm5lbDMyICAgICAgICAg
ICAgICAgICBQQVNTICAgICAgMjkuODYgc2Vjb25kcwpDaGVja0tlcm5lbExMVk0gICAgICAgICAg
ICAgICBQQVNTICAgICAgMzIuODIgc2Vjb25kcwpUZXN0UnVubmVyU2V0dXAgICAgICAgICAgICAg
ICBQQVNTICAgICAgNzEwLjc0IHNlY29uZHMKSW5jcmVtZW50YWxCdWlsZCAgICAgICAgICAgICAg
UEFTUyAgICAgIDI4LjIwIHNlY29uZHMKCkRldGFpbHMKIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjClRlc3Q6IEdpdExpbnQgLSBGQUlMCkRlc2M6IFJ1biBnaXRsaW50Ck91dHB1dDoKQmx1
ZXRvb3RoOiBoY2lfcWNhOiBXQ04zOTUwOiBEcm9wIGJhdWRyYXRlIGNoYW5nZSB2ZW5kb3IgZXZl
bnQKCjM5OiBCMSBMaW5lIGV4Y2VlZHMgbWF4IGxlbmd0aCAoMjIzPjgwKTogIkRpc2Nsb3N1cmU6
IExMTUdELTIgwrcgb3JpZ2luIE8wIChhbiBMTE0gYXNzaXN0YW50IGZvdW5kIHRoZSBidWcsIHdy
b3RlIHRoZSBmaXggYW5kIHRoZSBjb21taXQgbWVzc2FnZSBhbmQgcmFuIHRoZSBkZXZpY2UgdGVz
dHMgZHVyaW5nIHRoZSBhdXRob3IncyBQcm8xLVggcG9ydDsgYXV0aG9yIHJlYWQgaXQgYmFjayBh
bmQgYXR0ZXN0cyB0aGUgdGVzdDsgbm90IHNob3duIHVuZGVyc3Rvb2QpIgo0MDogQjEgTGluZSBl
eGNlZWRzIG1heCBsZW5ndGggKDE4NT44MCk6ICJMTE1HRDogdjAuMzsgYXNzdXJhbmNlPUEyOyBm
bGFncz1ULFI7IG9yaWdpbj17TzA6Ljc1LE8xOi4yNX07IG9yaWdpbl9oZWFkbGluZT1PMDsgc2Nv
cGU9bGludXhAYmx1ZXRvb3RoLW5leHQ6NjgzYThhYTczNjJjLGNvZGUrbWVzc2FnZXM7IGdyYWRl
ZC1ieT1jbGF1ZGUtb3B1cy01LTU7IHJldHJpZXZhbD1hdXRob3Itc2lkZSIKCgpodHRwczovL2dp
dGh1Yi5jb20vYmx1ZXovYmx1ZXRvb3RoLW5leHQvcHVsbC8xMzYxCgotLS0KUmVnYXJkcywKTGlu
dXggQmx1ZXRvb3RoCgo=

--===============7571616677064931670==--
