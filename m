Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792633;
	b=Ld9pXkdHIJWwaupPUuUZQbRL1YkmGsdCYqZCxwmGgyfWEima4jiLZActk6TfmPXxC3yu
	 pAS2/inB0hw0OyoohGWrOOsGyX//06IhqXpwKlfL5K8oTpr7pDBLZT86OhmPHKjekQPti
	 Mb2oMLFT1JKfXawmW9w5MqKJdHZZBc7mn4gatguS73sySrCqLuAQxNOPjeiZwiMmHsg+s
	 ZsI7PZIOEmUqsDYSfmnwiK82ukHoyfQtJOyO2quX0lMDjYpWJoL6uMJUM+tfHZgiwLLa+
	 DtFJH6txJAlJ2YFpojNufvtoLkRRXqOq+nttjfsAi1V7n1+aldElUjP5R5LnW2bVWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=KMyhpUTNHplOx4FJrXzFcf3RpiyvPEjylXRx0hdZsKo=;
	b=r9fXpKeQFf4yeBvIw09CTWJ6RpGNVLC9dtWIFGcumVAz8HtVdTbgbEiercJ0/T9DBN4Z
	 NzP2IYAzorqC8Tgnx2NmAm3m42dzWYAuxyZ0ROtjRuMjRYhcoNiU+3mwRB9ycBAXqqeBO
	 gBBloHfs6fWNOg0HzvIIgdynaGkxO3arg1ykdLlbH24dlo/pIMpisXb07p8Fxy5yNJAZR
	 yVyiHK4zTduTE6prThNY6AEn0CAZsEI1VxxX6sc7sy3USbsPvOTgQ57uSHSvIghJJJkVw
	 9tkSa5k+0mrsOcm5rk+u3l/eNle99CquxfLs/56hl+cqS6QD9+jcuB1dYKfCQufXlZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5yfVCMB;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2494606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 05:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2494606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5yfVCMB
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92110499585so5105606d6.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 21:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792632; x=1797397432; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KMyhpUTNHplOx4FJrXzFcf3RpiyvPEjylXRx0hdZsKo=;
        b=o5yfVCMBtlR1kaHdxzNursIJ5vcSSdPuq1MSLCIdNepmgxSNTbJEfl4kKjW7owZqPw
         XEvgzUUsok5PHV+SowCNk1F7FuxIS6+AamSwaETwM2U+xJh0l6CPrma62kxu77HOsoTG
         D0MxHFjqXsZHMc57lVsE7JZn8Il/glVISpOm+GRjsu8mTtBrQpMh774RSsmqgYtLj4cE
         tWIZHiO0On90SGcZ6OsCx8IyGCPr+BIMkF3xGeU8pUvvobQ7jRqQMrvzoWqWYcjKSiXR
         rlupHLkPp4fxLNi/t8syp0A4o8j3rn+XqBw1CzI8SIHuPQvzVSkVSsdlZJOT+YAYV8zo
         TX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792632; x=1797397432;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KMyhpUTNHplOx4FJrXzFcf3RpiyvPEjylXRx0hdZsKo=;
        b=wDMcOZAR1OL3OXUhdga9HdbTzk3HSzfQ/6QrtNHxr9iih1R6StT+qZ8/SbGEhFJMgb
         JJAodqSjL+Axb/qPYMIRhFboLOGVL0WRpd6Qp7p6oIoGCj6d1Q3b3xF2hmGsTSNXNB6T
         GSXJ6J3SFADrPqh8lXuJmn0O/flrlRmL22Dj5JZc72DRBYpFqEr8LVMQOjmq7qELPMtL
         /6KNOsPaVI8S6aZziMYxaEEjExRsk8KtSJnF/FomnwcbsMPq+0lRQeNdZxZfLXk19SIs
         p2ibh4SKOMhp1MOYridRdv602YbohvWfFgkiLhjiB1+j4lm5wRsfM33GKlwuaN/KHT4f
         GVqw==
X-Gm-Message-State: AB4q+uGvhFwytic+WIk2QRBe0LI/qmUCN5EI474LsYGoYt5/c0Yr7GRS
	qQwk06F1qae5P8vDPAAobvy9DwD5Ypfy2tkTZkkq1F1Spt8LgS/pgj76+CIGfg==
X-Gm-Gg: AZFdTZdGMZ15tt/+j/4w3hM52uC+DpitQzAqvAK6IqF1DeAp84SEsMmHe5iJYJqJ8Gf
	pnWP3S+P7ZPZQyevcyybAj0eB9F/gu+jhUvkjaIHEVfY02PSArm9HcNbT4UgCLhyVL5A8LxM88g
	CeK0R+13r/yk8tQoP6othJ+iURzleErLn6X4uLeZCGxl9NU47ptFZJo+m3KUUclzBC1M9d+eSCh
	vnq2Oq5BUZdnxuVqh6Am4qzB8BGPB0oX13xzKir4F6gPjwmyMlcWW8nAtUkAQVe88NXSaBoVkaQ
	awZjf4Uui3BFiLpSdLqL1liFZBukJiLWoxWPpshtwAel1R77RlsOA+vAGT9nJ/uAC4OfN1BA3bI
	pJUqEzbpHkS4vVMkW1+HYfLLxrHRIxS3w6urbgKiaS1JL0MgIkSjCDzLx4ks+RGDiNJDJs/KTf/
	UHYeeX5TPhw/PYcctxk+bqxUD0X0slf+8T/titlU+S9MmllcMJ6i++qrCJa31EhiFUURLhdqKkg
	Sb/1yChf4pLuWR5haQXjevqG/wpcRHCZ6IHGT2wkJCLFBQKe6IqC5dbpMmk/Q==
X-Received: by 2002:a05:6214:27ea:b0:921:2840:9ff5 with SMTP id 6a1803df08f44-923c36a5021mr20867056d6.9.1796792631773;
        Tue, 08 Dec 2026 21:03:51 -0800 (PST)
Received: from [172.17.0.2] ([13.92.34.148])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3128c6esm10338796d6.14.2026.12.08.21.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:03:51 -0800 (PST)
Message-ID: <6b18e137.e869fc0f.8d030.a9dc@mx.google.com>
Date: Tue, 08 Dec 2026 21:03:51 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8152051482531850391=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,v2] adapter: Fix discovery filter RSSI and Pathloss matching
In-Reply-To: <20261123162240.387240-1-simon.mikuda@streamunlimited.com>
References: <20261123162240.387240-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8152051482531850391==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v2] adapter: Fix discovery filter RSSI and Pathloss matching
   Pull Request: https://github.com/bluez/bluez/pull/2885
   Created:      2026-11-24 00:56:28+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============8152051482531850391==--
