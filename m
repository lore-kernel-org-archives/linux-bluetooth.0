Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795741;
	b=LPBJBRaOf6O6FoDNxgWpLlP7AaIXkxhmZzOFJuM0ItcTI3nNtTAMiFggQjDdbIPShzVv
	 Zy6PxIu2KZC1+pQDeSmIfdHujwUMScQjuWHMgP6g+LnfYIuYdiMLlr97r9URYVH3Z1mse
	 cotLcfdAgpkMdLXZ1B4Y3j8zNTauVHqMuu3E/bH7X/5OTXs1i1WsKVRMocmoVqSoAl8k5
	 ZvD4iAJK1OYxutbMu/DyVDxMe1SbRmaFEwJvy3hyaaNvQcXGkQz0ykZLSUe++P/IRqISo
	 8U7/1Yu1yNRjy1hAQfHm9M2Om5PXcUoc176q1CsFxILPWs9GdS2AJ8nqP80nIL8asgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=YWTbF3U9Hrc/Tw9qlNfqhzKRn7LzJQgYcD55RDi/BB8=;
	b=tajS84GSqoD6ZUjBDWhh2+AA4aUSUwCQ0mgKTqhI7uG/pXPotGPncMXjOgNOsglprFxV
	 SJXmEKVVbN3OjZiX5WEv32HzJnS1zC5vsCHrVMCr3i771nvcigz0nQ0wG5mBgBU23KAqC
	 zqpqDQaiBrFoaDUVk/+e2Fx+tbpFUbD5Np94KiC3cFtPBnfD9jlxkYpLmsZghWjiZ72C+
	 +C/8n/aSHErDznROyw5hjgzb/gIUxuxR+65Xnip02cgh2aGn5aLCZ6nrJNGwkDCus8E1w
	 6KxCbksUpzXIg/5/iq8fymGe+6ANf62JimPh5SePIuEYuTeLrfjNeVMZVxXM6m4VMMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKe3hvrS;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0AE606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 05:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKe3hvrS
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b0dba37a7fso5401887b3.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 21:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795740; x=1797400540; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YWTbF3U9Hrc/Tw9qlNfqhzKRn7LzJQgYcD55RDi/BB8=;
        b=dKe3hvrSuiY8UHw7/+rbQ0ACelZXC9L5nxeRiXvthDhtrDB7HZHf4US62f8y2dHomG
         7g9UineHBoMhy4H5hZgQ59/AsZxYTFaV6XZNo0Gve6LDznzQg2iv6FeSSjf7hQJHD1Sk
         F9BKo3N8dbLcYraMQpOaNrKcJEARkui6XVvWUgdGdGLxVNe7VaPvCAagwiHW4DBumP3C
         2kMJmxpWpco8evHE0eXSNftQJl0/DXVVF8KbMEVnEIHJSN9knJro1IQ6+IxFhSj6ijVD
         bBPyQzEuQ1zMhEMYQplpoJL0jVPHOXD1EQ+Ahv3z4pey03H2jOiW23UkHL0tsu5rdZ/q
         kWVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795740; x=1797400540;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YWTbF3U9Hrc/Tw9qlNfqhzKRn7LzJQgYcD55RDi/BB8=;
        b=MED/ET9OEPvahLd8g2LXHg/pT1ROfTmyKnlbpc3/3ifqJocYYxvnW86iudrxpxNXUr
         ZuCQoCDzs2LtwsmmBCBjTcd0iJ7RNfwoOIAszwqCzPJjgCe5rOgU3wO4iz84jfMSMOTR
         BP8TmbXH9yhWe316GbLVzhQrNKIwYSrGPGuesHIyCfBlw0qt55jdrcpadGPLgpbkXagx
         DNdFPDe9SZKqxV7PfAQhKW6T5exEm4fhaFKd3fRu55U3sMUnIwtAIT80ge0O05BFgDAm
         qCwz+p/eJ+lcBQgdIFvlh2T1cPUyqGLTnCGbQ3GJYGrR3PM3P1m1QWT1EfKPOx19XT5r
         OjoA==
X-Gm-Message-State: APuU4Z/K7W0wLl8ogl/EAZJr8ihWUCcvwz866OBw9k1H61wgtmRegcyT
	fI9NHWIdeK6++Cf/x5ZJJfc3+9qyhoTkfMOv7U7pX7s9Uc41DFAjeKhBerKb2g==
X-Gm-Gg: AZFdTZdzWBcrn58stoFvo/5HwTW3UKHjwYOsQGJ56PG21nN7mjXFAh00m9ZipDFb9X4
	UHcjrMfcW1EVvisbiBUZwcjBHZy+vSJMGDYO9T6Vgxyqj54h+RZf0VZRUR7OCxzsSCI0+UtBPSy
	8fd/q443E48FelDsMAGNjgug+NjE3OsN+jf8VkgZjskuUIgbxn5wBTDjNmMFxJnFMSssOo7VIZe
	x7I7UsCtQ2gey/XgUF3DQe2BqnL6N2ojgfqdzwjodoMlQTUSc+Efrepagqd22MGK4UFFe9hDQ1S
	K8sV1yejYQ9gXqJ+hGP2CQRLnXEotpaC+NfMLkwjlqS02zjVN/8/uzjnXz1DwBl6RTJYTZbOwoI
	9/0goqdcrkWO0oaClCXHQ52KpJ0BLBW1UH3MGeIl38hlOO2puVCcUQYh5M+rFhqJfr57pIanHat
	vY7gvCtvVmN7/GzlGMsTEMFOxZlgBsUVxC9EeEPnyL5bgDj2qEcqokiN95IjdapyS9PXKdtuADI
	NupmWyoNjkistikj3hBfMY8PYETj9743zVyTrJ3IRzzaUHL5UHQYN3O0Mazwvo=
X-Received: by 2002:a05:690c:c511:b0:8b3:2d65:2c80 with SMTP id 00721157ae682-8b735b1c4camr6445677b3.54.1796795739613;
        Tue, 08 Dec 2026 21:55:39 -0800 (PST)
Received: from [172.17.0.2] ([134.138.42.35])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366c0bf8sm5962527b3.28.2026.12.08.21.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:55:39 -0800 (PST)
Message-ID: <6b18ed5b.17b17118.3a3312.a9d1@mx.google.com>
Date: Tue, 08 Dec 2026 21:55:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6200838678708078509=="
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
To: linux-bluetooth@vger.kernel.org, apusaka@google.com
Subject: RE: [BlueZ,RESEND] shared/ad: Return NULL instead of false in bt_ad_has_data
In-Reply-To: <20261209024525.3378545-1-apusaka@google.com>
References: <20261209024525.3378545-1-apusaka@google.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6200838678708078509==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236455/

---Test result---

Test Summary:
CheckPatch                    PASS      0.43 seconds
GitLint                       PASS      0.32 seconds
BuildEll                      PASS      18.21 seconds
BluezMake                     PASS      271.63 seconds
CheckSmatch                   PASS      246.89 seconds
bluezmakeextell               PASS      89.28 seconds
TestFunctional                PASS      1107.47 seconds
IncrementalBuild              PASS      270.89 seconds
ScanBuild                     PASS      955.61 seconds



https://github.com/bluez/bluez/pull/3006

---
Regards,
Linux Bluetooth


--===============6200838678708078509==--
