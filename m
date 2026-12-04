Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400930;
	b=1OuGw83b0FxcvYbbiWCXKiYhtp7LpbEccL5ZnvBtTdaW2GlvabTx316dWZLoVuYNL+LZ
	 OzTRZL3b084OBrOSqe7vPpQ9BZbchhhg0yFa9sf+qsp8B2UfU7VzYOF6+Bdezpi3ha/pN
	 zurhCRarcS7c7qTOVDGnY6IACdYqh9ebUdmrV7n2XePQQ5cRC3fz9UaHq8x+5KhEZ8mEO
	 UbqcwU5OPGK+L/fqe5rW0eVz4ThjvIYCoEmwoP10SXPoEGbnz+Fc/Kh+pHYwMFx50GSc5
	 jofHx1b7QQ4dRWlflF2v16zBNnUmaKgBygHD8glSnLtYD7DFQJ+gcD9wV6Ut7WqMppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ra4k15C6BbscAU6taS3M2T3+tFiKszAMAVqZDTnrBog=;
	b=OeGVW1/CzBRajOQ3QbjNAPCnjP6EWeOtdIRgFpJoyEUlboFBLxDjDq5YGfa1lmV0vMKj
	 PNAE+lnbxOxHw8smvRsjKaMfj3txxxHJUNPVntJ2oPcDjPfrjTGYuIARpfhtdYcagdCSQ
	 3j5I1bqviAts9ppQdpXkezriWOAtzxX2GvBKE5VPv/FJwoeEgIIsgQxED/JimZbqxHx4d
	 0RtoIeemwlgPBuI69+itPXxsk26aGDtwFnsYN6PgpS+Jsbka2mQf96APBAMu5F2pQ+W6u
	 fRgdo6NbFzyXJqOtvPse+RHWUF8auf5V4Rb4W8+v7PAnRP2SNK2iLxS2AppL0ihvUuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="euMBLvJ/";
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCE4606A32F
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DCE4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euMBLvJ/
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53639b8903bso13107551cf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 08:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400929; x=1797005729; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ra4k15C6BbscAU6taS3M2T3+tFiKszAMAVqZDTnrBog=;
        b=euMBLvJ/iJt1b3ENp09akClBB5dmvQeYAgIa1Jg3gtOhpnqZoyDwnNF5rDb9yC94To
         v25s9EZC13HTN2kPzg8oQoLF8hk85ttNfnhlL8+N5W3aOWT1RTfCMX/zJHdqIJfWBKbM
         UDolz42C/BO7i8NXgtwu2E4PSZobNv0bMmmgpzvEScMwgLDiV2+u76t2g57UgI+62WN6
         THL+esGweifh2cDqVCtg9QRlpnBl58Pn9xsFJypy5PWxSXShaV3+JuXZrW6yqxW89TMh
         MfSq5m6POyB1hZ4SXppdB5zk1famfVJJOtCF2vfSixMLZ0W4ISbBBw7h2F2p3Eb6+Eqt
         HowA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400929; x=1797005729;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ra4k15C6BbscAU6taS3M2T3+tFiKszAMAVqZDTnrBog=;
        b=SUladYedWkRRAxn+ZuwZg84T8ZvAbrevGwX0ybJdrVN9VLVt6JlHSQy3SpsMRDWFOU
         YOa01l9UqHuG3fl9Ja2B6O/92xkMWImFPsv1VR28OkXq3oLRYgFeLE2pszda1L4yI6ES
         9YTBcSID0+SbLhUnYNb099KYv45JE2dCnZ/lp+ndq9z7Bi5aGLtcaxi0Y17MEp5THh3i
         vUATJYROSOExC0m1JnVk742UEphtCKaebmnzmUGPB8jAZIGe+jbdeQd+PuzuOywSxRC7
         VIr2AEv/L+d+uLwXwIVUn1Zsg25ayOT7MjYL3qCRX+C1uwvLKGSQBhAcAyN9+j+wn5oO
         zGXg==
X-Gm-Message-State: APuU4Z8j4M37dZCqUw7eqjcuEeTCXsYNDC2ATWbdDGzhFsg/8lL1aBYp
	x190C3Kb3eJytvK52u5jA8kULqEijCA7UfOtqTMubus9107JE0ILwWqF1GNLJg==
X-Gm-Gg: AZFdTZdT9U6hrnEE4YKl6uF8dZjVQA7TnphbhXWNHgtUG8pbbONultLDBDioQ4ftiTG
	OnuRx3Uy0r92n0eOxXslrt0ARa0kEaO+TRWI2TjFsjkrhCWJIk9YlWdgZQ3iIEppODNQuXPPYWP
	yzEf1RdUENRxcvdY3DkA55rh8lWovqzk7n8v2W1QDP399Trg74Ac2cb3keKhPYf8+FQLh1VXeHW
	AdZZiaYOen9pBq/IkiQ5DdC0mR9womGTQzbTCtMFwwsegrD69pwLDnEaxPkYs5L+p6v3ANRIOYQ
	wzeCQZ36NXzg/0I6XJsZ82o9LDCro0wBuj9vQHpC1AcoZAb+youYv5pIaP1nRK+ItqpWtxBux5d
	oCHij5yZVIvxSExJHm9pczsDOe+CDdC0V2Rh5chujgPOwl9wktUrhcIBxZ76VFiJBI7bfrUkzBR
	LTSDryUW3pAol0lVSiXtQffSZ2SAkMdgrGf/jvuNjq9YTtNuBScWPvZlvVC7fDLOxMxVNz8sScR
	wSnqSNavyraMrFcDfJkV8C28uYjFYiVrnT8tEj1zGZYttHRfmxxxB5rqprsKZv/ptl5fp7NskGQ
	/wo4Wogfbv2o7mRJvDPh4uPF2sen
X-Received: by 2002:a05:622a:1b10:b0:55d:1944:a2b1 with SMTP id d75a77b69052e-55e38d7deabmr37822761cf.32.1796400928569;
        Fri, 04 Dec 2026 08:15:28 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-72.compute-1.amazonaws.com. [3.41.210.72])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c16sm23385591cf.10.2026.12.04.08.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:15:27 -0800 (PST)
Message-ID: <6b12e71f.115989c8.8e81e.c28d@mx.google.com>
Date: Fri, 04 Dec 2026 08:15:27 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4141984934232846294=="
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
Subject: RE: [BlueZ] shared/ad: Return NULL instead of false in bt_ad_has_data
In-Reply-To: <20261119065641.2510361-1-apusaka@google.com>
References: <20261119065641.2510361-1-apusaka@google.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4141984934232846294==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] shared/ad: Return NULL instead of false in bt_ad_has_data
   Pull Request: https://github.com/bluez/bluez/pull/2847
   Created:      2026-11-19 08:48:38+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4141984934232846294==--
